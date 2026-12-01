# Calculator - React Native for Windows

This sample showcases the usage of React Native for Windows to build a simple calculator. It includes implementations in C# and C++/WinRT.

It currently targets React Native Windows 0.77.

### Setup
First, make sure you've met the [React Native Windows System Requirements](https://microsoft.github.io/react-native-windows/docs/rnw-dependencies).

Then, within the csharp or cppwinrt folder, install the application's dependencies using Node.js 22 LTS and the pinned Yarn 4.19.0:

```cmd
yarn --version
yarn install --immutable
```

An existing Yarn launcher delegates to the checked-in release. Without one,
replace `yarn` with `node .yarn/releases/yarn-4.19.0.cjs`.
Keep `.yarn` and `.yarnrc.yml` when copying an implementation folder.
Use `yarn install` without `--immutable` for intentional dependency updates,
and commit `yarn.lock`.

Alternatively, you can use npm:

```cmd
npm install
```

### Run
Once you have all of the dependencies installed, you can run the application with the following command:

```cmd
npx @react-native-community/cli@latest run-windows
```

The command will:
* Build the application and all dependencies
* Deploy the application
* Launch the React Native Server and Debugger
* Launch the application

### Upgrade
To upgrade either sample to the latest version of RNW, see their individual readme file.
