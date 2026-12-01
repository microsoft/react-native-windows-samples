# Native Module C++ Sample - React Native for Windows

See [../README.md](../README.md) for more details of this sample.

>**Note: Don't build your own projects directly out of this sample. When you publish a native module (as source), you'll want to create a new project with the correct metadata. This will also make sure that you're using unique identifiers in your project files to avoid conflicts with other native modules.**

### Setup

First, make sure you've met the [React Native Windows System Requirements](https://microsoft.github.io/react-native-windows/docs/rnw-dependencies).

Use Node.js 22 LTS and the pinned Yarn 4.19.0 to install the module's dependencies and build the TypeScript:

```cmd
yarn --version
yarn install --immutable
yarn prepare
```

An existing Yarn launcher delegates to the checked-in release. Without one,
replace `yarn` with `node .yarn/releases/yarn-4.19.0.cjs`.
Copy the whole library root, including `.yarn`, `.yarnrc.yml`, and `example`,
to preserve the release and workspace configuration.
For intentional dependency updates, use `yarn install` without `--immutable`
and commit `yarn.lock`. The `example` app shares the library's install.

### Run

To run the example app (targeting the New Architecture) and see that the module works:

```cmd
yarn example windows
```

### Upgrade

First run the **Setup** steps above. Then run the `UpgradeSmokeTest.ps1` script with the target RNW version (usually `latest`):

```ps1
..\..\..\.github\scripts\UpgradeSmokeTest.ps1 latest $True $True $True
```

Then call the following to update the JS and codegen with:

```cmd
yarn prepare
yarn codegen-windows
```

Finally, build and verify the example app as per the **Run** steps above. If the app works without issue, then go ahead and submit the PR with your changes.
