const path = require('path');
const HtmlBundlerPlugin = require('html-bundler-webpack-plugin');

module.exports = {
    mode: 'production',
    devtool: 'inline-source-map',
    plugins: [
        new HtmlBundlerPlugin({
            entry: { index: './src/index.html' },
            js: { filename: '[name].[contenthash:8].js' },
            css: { filename: '[name].[contenthash:8].css' },
        }),
    ],
    module: {
        rules: [
            {
                test: /\.tsx?$/,
                use: 'ts-loader',
                exclude: /node_modules/,
            },
            {
                test: /\.css$/i,
                use: 'css-loader',
            },
            {
                test: /\.png$/,
                type: 'asset/resource',
            },
        ],
    },
    resolve: {
        extensions: ['.tsx', '.ts', '.js'],
    },
    optimization: {
        splitChunks: {
            cacheGroups: {
                vendors: {
                    test: /[\\/]node_modules[\\/].*\.[cm]?js$/,
                    chunks: "all",
                },
            },
        },
    },
    output: {
        path: path.resolve(__dirname, 'dist'),
        clean: true,
    },
};
