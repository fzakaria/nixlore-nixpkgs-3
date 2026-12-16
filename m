From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] doc: use ASCII quotes
Date: Wed, 16 Dec 2026 21:41:23 +0000
Message-ID: <603420.patch.b369955705f4@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/b369955705f48932134af3874e83c913874f6d61
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214123.gxGskf6aJ4tdrh6SRVmh2MHEzHwn76ca3FWaZkWG46s@z>

---
 CONTRIBUTING.md                               |  16 +-
 ci/github-script/reminders/docs-styleguide.md |   4 +-
 doc/README.md                                 |   2 +-
 doc/hooks/autoconf.section.md                 |   2 +-
 doc/hooks/cmake.section.md                    |   2 +-
 doc/languages-frameworks/cuda.section.md      |   2 +-
 doc/languages-frameworks/gnome.section.md     |  14 +-
 doc/languages-frameworks/haskell.section.md   |  28 +--
 doc/languages-frameworks/perl.section.md      |   6 +-
 doc/languages-frameworks/php.section.md       |   2 +-
 doc/languages-frameworks/python.section.md    |   2 +-
 doc/languages-frameworks/swift.section.md     |   4 +-
 doc/languages-frameworks/vim.section.md       |   2 +-
 doc/packages/linux.section.md                 |   4 +-
 doc/stdenv/cross-compilation.chapter.md       |  10 +-
 doc/stdenv/meta.chapter.md                    |  14 +-
 doc/stdenv/multiple-output.chapter.md         |  12 +-
 doc/stdenv/platform-notes.chapter.md          |  60 +++----
 doc/stdenv/stdenv.chapter.md                  | 162 +++++++++---------
 doc/using/configuration.chapter.md            |   2 +-
 nixos/README.md                               |   4 +-
 .../administration/boot-problems.section.md   |   4 +-
 .../administration/systemd-state.section.md   |   2 +-
 .../configuration/abstractions.section.md     |   2 +-
 .../manual/installation/installing.chapter.md |   2 +-
 nixos/doc/manual/preface.md                   |   2 +-
 .../services/desktop-managers/gnome.md        |  16 +-
 .../services/desktop-managers/pantheon.md     |   2 +-
 .../services/networking/firefox-syncserver.md |   2 +-
 .../modules/services/networking/meshtastic.md |   2 +-
 nixos/modules/services/web-apps/akkoma.md     |   2 +-
 pkgs/README.md                                |  88 +++++-----
 .../textlint-rule-en-max-word-count/test.md   |   2 +-
 pkgs/development/compilers/swift/README.md    |   4 +-
 pkgs/misc/documentation-highlighter/README.md |   2 +-
 .../typesetting/tex/texlive/UPGRADING.md      |   2 +-
 36 files changed, 244 insertions(+), 244 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index ee4e6ddb6675..63211d7380fd 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -169,13 +169,13 @@ Please enable sandboxing **before** building the package by adding the following
 #### Built on platform(s)
 
 Many Nix packages are designed to run on multiple platforms.
-As such, it’s important to let the maintainer know which platforms you have tested on.
-It’s not always practical to test all platforms, and it’s not required for a pull request to be merged.
+As such, it's important to let the maintainer know which platforms you have tested on.
+It's not always practical to test all platforms, and it's not required for a pull request to be merged.
 Only check the platforms you tested the build on in this section.
 
 #### Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
 
-Packages with automated tests are likely merged quicker, because they don’t require as much manual testing.
+Packages with automated tests are likely merged quicker, because they don't require as much manual testing.
 If there are existing tests for the package, they should be run.
 NixOS tests can only be run on linux.
 For more details on writing and running tests, see the [section in the NixOS manual](https://nixos.org/nixos/manual/index.html#sec-nixos-tests).
@@ -936,7 +936,7 @@ Before submission, they must establish a reasonable level of understanding of th
 A contributor submitting a contribution intended for inclusion in Nixpkgs is also responsible for ensuring that it is [appropriately licensed](https://github.com/NixOS/nixpkgs/blob/master/COPYING) and credited, and not encumbered by any incompatible copyright.
 
 When output from automated tooling is used in contributions, a contributor must establish confidence in that output.
-This can be achieved by establishing confidence in the correctness of the tooling’s logic, manual review of the included output, or using further automation to verify the output (e.g. programmatically checking whether a refactor avoids causing rebuilds).
+This can be achieved by establishing confidence in the correctness of the tooling's logic, manual review of the included output, or using further automation to verify the output (e.g. programmatically checking whether a refactor avoids causing rebuilds).
 As the inner workings of LLM‐based AI tools cannot be sufficiently understood at present, only the latter two options are available when those are used; vibe coding without review is not permitted.
 When automation is used to verify output, the verification tooling itself must be disclosed and reviewed in line with this policy.
 
@@ -966,7 +966,7 @@ Pull request summaries and review comments must be disclosed separately to commi
 
 The following situations are fully or partially exempt:
 
-- Use of standard deterministic editor/IDE/formatter/text transformation tooling to produce changes that the author manually reviews and understands is exempt, including inline “auto‐completion” (even if LLM‐based) of short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway.
+- Use of standard deterministic editor/IDE/formatter/text transformation tooling to produce changes that the author manually reviews and understands is exempt, including inline "auto‐completion" (even if LLM‐based) of short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway.
 
 - Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, other maintainer‐approved bots that run update scripts, and the Nixpkgs security tracker bot.
 
@@ -991,11 +991,11 @@ The following situations are fully or partially exempt:
 
 ## Enforcement
 
-If you believe that someone is using automation without appropriate disclosure and review, you can politely ask them if that’s the case and point them to this policy as appropriate.
-Please assume good faith and remain civil; it’s not always possible to determine, and it is more likely that someone overlooked this policy than deliberately violated it.
+If you believe that someone is using automation without appropriate disclosure and review, you can politely ask them if that's the case and point them to this policy as appropriate.
+Please assume good faith and remain civil; it's not always possible to determine, and it is more likely that someone overlooked this policy than deliberately violated it.
 
 If a contribution is clearly in violation of the policy (e.g. the contributor admits it was not followed, or there are AI tool attributions that do not meet our required format), it can be closed or hidden, preferably after informing the contributor of the policy and giving them a chance to address the violations.
-Deliberate violations of this policy are considered to break the [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) clause against “Wasting other people’s time with low quality contributions, including but not limited to LLM and bot spam”.
+Deliberate violations of this policy are considered to break the [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) clause against "Wasting other people's time with low quality contributions, including but not limited to LLM and bot spam".
 Repeated violations are grounds for further moderation action.
 
 ## Credits
diff --git a/ci/github-script/reminders/docs-styleguide.md b/ci/github-script/reminders/docs-styleguide.md
index db30873ca5bf..67167b30e53a 100644
--- a/ci/github-script/reminders/docs-styleguide.md
+++ b/ci/github-script/reminders/docs-styleguide.md
@@ -2,8 +2,8 @@ Thanks for contributing to the documentation.
 
 Follow the [documentation style guide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md), especially:
 
-- Show, don’t tell. Start with a minimal working example. Explain after the code.
-- Avoid meta-commentary. Don’t write "This section explains how to…".
+- Show, don't tell. Start with a minimal working example. Explain after the code.
+- Avoid meta-commentary. Don't write "This section explains how to…".
 - Use present tense, imperative mood, and active voice. For example: "Run the command," not "The user should run the following command."
 - Avoid vague references like "this" when the referent is unclear. Write "This command creates a folder," not "This will create a folder."
 - Be direct. Avoid "should", "might", "typically", and "usually".
diff --git a/doc/README.md b/doc/README.md
index 22de77c62a07..58aa9de4675b 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -324,7 +324,7 @@ These literal kinds are used mostly in NixOS option documentation.
 
 Set off from the text to bring attention to something.
 
-It uses pandoc’s [fenced `div`s syntax](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/fenced_divs.md):
+It uses pandoc's [fenced `div`s syntax](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/fenced_divs.md):
 
 ```markdown
 ::: {.warning}
diff --git a/doc/hooks/autoconf.section.md b/doc/hooks/autoconf.section.md
index 346daa752201..685f04d661d1 100644
--- a/doc/hooks/autoconf.section.md
+++ b/doc/hooks/autoconf.section.md
@@ -1,4 +1,4 @@
 # Autoconf {#setup-hook-autoconf}
 
 The `autoreconfHook` derivation adds `autoreconfPhase`, which runs autoreconf, libtoolize and automake, essentially preparing the configure script in autotools-based builds.
-Most autotools-based packages come with the configure script pre-generated, but this hook is necessary for a few packages and when you need to patch the package’s configure scripts.
+Most autotools-based packages come with the configure script pre-generated, but this hook is necessary for a few packages and when you need to patch the package's configure scripts.
diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index 0866c84fb25c..c9eec6f7d324 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -10,7 +10,7 @@ Some additional flags are passed in to give similar behavior to configure-based
 
 By default, parallel building is enabled as CMake supports parallel building almost everywhere.
 
-You can disable this hook’s behavior by setting `configurePhase` to a custom value, or by setting `dontUseCmakeConfigure`.
+You can disable this hook's behavior by setting `configurePhase` to a custom value, or by setting `dontUseCmakeConfigure`.
 
 ## Variables controlling CMake {#cmake-variables-controlling}
 
diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index f71a09ac2092..61cf08024d8f 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -373,7 +373,7 @@ Feedback is welcome in GitHub Issues tagging @NixOS/cuda-maintainers or on [Matr
 
 The CUDA Toolkit is a suite of CUDA libraries and software meant to provide a development environment for CUDA-accelerated applications.
 Until the release of CUDA 11.4, NVIDIA had only made the CUDA Toolkit available as a multi-gigabyte runfile installer.
-From CUDA 11.4 and onwards, NVIDIA has also provided CUDA redistributables (“CUDA-redist”): individually packaged CUDA Toolkit components meant to facilitate redistribution and inclusion in downstream projects.
+From CUDA 11.4 and onwards, NVIDIA has also provided CUDA redistributables ("CUDA-redist"): individually packaged CUDA Toolkit components meant to facilitate redistribution and inclusion in downstream projects.
 These packages are available in the [`cudaPackages`](https://search.nixos.org/packages?channel=unstable&type=packages&query=cudaPackages) package set.
 
 While the monolithic CUDA Toolkit runfile installer is no longer provided, [`cudaPackages.cudatoolkit`](https://search.nixos.org/packages?channel=unstable&type=packages&query=cudaPackages.cudatoolkit) provides a `symlinkJoin`-ed approximation which common libraries.
diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 722d6b9cfed5..98e636d67cfc 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -4,7 +4,7 @@
 
 Programs in the GNOME universe are written in various languages but they all use GObject-based libraries like GLib, GTK or GStreamer.
 These libraries are often modular, relying on looking into certain directories to find their modules.
-However, due to Nix’s specific file system organization, this will fail without our intervention.
+However, due to Nix's specific file system organization, this will fail without our intervention.
 Fortunately, the libraries usually allow overriding the directories through environment variables, either natively or thanks to a patch in nixpkgs.
 [Wrapping](#fun-wrapProgram) the executables to ensure correct paths are available to the application constitutes a significant part of packaging a modern desktop application.
 In this section, we will describe various modules needed by such applications, environment variables needed to make the modules load, and finally a script that will do the work for us.
@@ -26,7 +26,7 @@ This dependency is often not mentioned by upstream, you should grep for `org.gno
 
 ### GIO modules {#ssec-gnome-gio-modules}
 
-GLib’s [GIO](https://developer.gnome.org/gio/stable/ch01.html) library supports several [extension points](https://developer.gnome.org/gio/stable/extending-gio.html).
+GLib's [GIO](https://developer.gnome.org/gio/stable/ch01.html) library supports several [extension points](https://developer.gnome.org/gio/stable/extending-gio.html).
 Notably, they allow:
 
 - implementing settings backends (already [mentioned](#ssec-gnome-settings))
@@ -38,7 +38,7 @@ The modules are typically installed to `lib/gio/modules/` directory of a package
 
 In particular, we recommend:
 
-- adding `dconf.lib` for any software on Linux that reads [GSettings](#ssec-gnome-settings) (even transitively through e.g. GTK’s file manager)
+- adding `dconf.lib` for any software on Linux that reads [GSettings](#ssec-gnome-settings) (even transitively through e.g. GTK's file manager)
 - adding `glib-networking` for any software that accesses network using GIO or libsoup – glib-networking contains a module that implements TLS support and loads system-wide proxy settings
 
 To allow software to use various virtual file systems, `gvfs` package can be also added.
@@ -155,7 +155,7 @@ Same as the above but does not bring `gtk3` and `librsvg` into the closure.
 
 The hooks do the following:
 
-- `wrapGApps*` hook itself will add the package’s `share` directory to `XDG_DATA_DIRS`.
+- `wrapGApps*` hook itself will add the package's `share` directory to `XDG_DATA_DIRS`.
 
 - []{#ssec-gnome-hooks-glib} `glib` setup hook will populate `GSETTINGS_SCHEMAS_PATH` and then `wrapGApps*` hook will prepend it to `XDG_DATA_DIRS`.
 
@@ -165,12 +165,12 @@ But when there are more than two loader packages, this logic will break.
 One possible solution would be constructing a custom cache file for each package containing a program like `services/x11/gdk-pixbuf.nix` NixOS module does.
 `wrapGApps*` hook copies the `GDK_PIXBUF_MODULE_FILE` environment variable into the produced wrapper.
 
-- []{#ssec-gnome-hooks-gtk-drop-icon-theme-cache} One of `gtk3`’s setup hooks will remove `icon-theme.cache` files from package’s icon theme directories to avoid conflicts.
+- []{#ssec-gnome-hooks-gtk-drop-icon-theme-cache} One of `gtk3`'s setup hooks will remove `icon-theme.cache` files from package's icon theme directories to avoid conflicts.
   Icon theme packages should prevent this with `dontDropIconThemeCache = true;`.
 
 - []{#ssec-gnome-hooks-dconf} `dconf.lib` is a dependency of `wrapGApps*` hook, which then also adds it to the `GIO_EXTRA_MODULES` variable.
 
-- []{#ssec-gnome-hooks-hicolor-icon-theme} `hicolor-icon-theme`’s setup hook will add icon themes to `XDG_ICON_DIRS`.
+- []{#ssec-gnome-hooks-hicolor-icon-theme} `hicolor-icon-theme`'s setup hook will add icon themes to `XDG_ICON_DIRS`.
 
 - []{#ssec-gnome-hooks-gobject-introspection} `gobject-introspection` setup hook populates `GI_TYPELIB_PATH` variable with `lib/girepository-1.0` directories of dependencies, which is then added to wrapper by `wrapGApps*` hook.
   It also adds `share` directories of dependencies to `XDG_DATA_DIRS`, which is intended to promote GIR files but it also [pollutes the closures](https://github.com/NixOS/nixpkgs/issues/32790) of packages using `wrapGApps*` hook.
@@ -197,7 +197,7 @@ You can also pass additional arguments to `makeWrapper` using `gappsWrapperArgs`
 ## Updating GNOME packages {#ssec-gnome-updating}
 
 Most GNOME package offer [`updateScript`](#var-passthru-updateScript), it is therefore possible to update to latest source tarball by running `nix-shell maintainers/scripts/update.nix --argstr package nautilus` or even en masse with `nix-shell maintainers/scripts/update.nix --argstr path gnome`.
-Read the package’s `NEWS` file to see what changed.
+Read the package's `NEWS` file to see what changed.
 
 ## Frequently encountered issues {#ssec-gnome-common-issues}
 
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index f1369d5e47f7..0714f15b5bfd 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -13,7 +13,7 @@ The compiler and most build tools are exposed at the top level:
 - `ghc` is the default version of GHC
 - Language specific tools: `cabal-install`, `stack`, `hpack`, …
 
-Many “normal” user-facing packages written in Haskell, like `niv` or `cachix`, are also exposed at the top level, and there is nothing Haskell specific to installing and using them.
+Many "normal" user-facing packages written in Haskell, like `niv` or `cachix`, are also exposed at the top level, and there is nothing Haskell specific to installing and using them.
 
 All of these packages are originally defined in the `haskellPackages` package set.
 The same packages are re-exposed with a reduced dependency closure for convenience (see `justStaticExecutables` or `separateBinOutput` below).
@@ -31,7 +31,7 @@ For packages that are part of [Stackage] (a curated set of known to be compatibl
 For all other packages we use the latest version from [Hackage](https://hackage.org) (the repository of basically all open source Haskell packages).
 See [below](#haskell-available-versions) for a few more details on this.
 
-Roughly half of the 16K packages contained in `haskellPackages` don’t actually build and are [marked as broken semi-automatically](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml).
+Roughly half of the 16K packages contained in `haskellPackages` don't actually build and are [marked as broken semi-automatically](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml).
 Most of those packages are deprecated or unmaintained, but sometimes packages that should build, do not build.
 Very often fixing them is not a lot of work.
 
@@ -53,7 +53,7 @@ Every package set also re-exposes the GHC used to build its packages as `haskell
 
 ### Available package versions {#haskell-available-versions}
 
-We aim for a “blessed” package set which only contains one version of each package, like [Stackage], which is a curated set of known to be compatible packages.
+We aim for a "blessed" package set which only contains one version of each package, like [Stackage], which is a curated set of known to be compatible packages.
 We use the version information from Stackage snapshots and extend it with more packages.
 Normally in Nixpkgs the number of building Haskell packages is roughly two to three times the size of Stackage.
 For choosing the version to use for a certain package we use the following rules:
@@ -83,7 +83,7 @@ It will look at all Haskell package versions known on Hackage and try to pick fo
 Those versions need to satisfy all the version constraints given in the `.cabal` file of your package and all its dependencies.
 
 The [Haskell builder in nixpkgs](#haskell-mkderivation) does no such thing.
-It will take as input packages with names of the desired dependencies and just check whether they fulfill the version bounds and fail if they don’t (by default, see `jailbreak` to circumvent this).
+It will take as input packages with names of the desired dependencies and just check whether they fulfill the version bounds and fail if they don't (by default, see `jailbreak` to circumvent this).
 
 The `haskellPackages.callPackage` function does the package resolution.
 It will, e.g., use `haskellPackages.aeson`which has the default version as described above for a package input of name `aeson`.
@@ -106,8 +106,8 @@ Thus, to get the best experience, make sure that your project can be compiled us
 A result of this setup is, that getting a valid build plan for a given package can sometimes be quite painful, and in fact this is where most of the maintenance work for `haskellPackages` is required.
 Besides that, it is not possible to get the dependencies of a legacy project from nixpkgs or to use a specific stack solver for compiling a project.
 
-Even though we couldn’t use them directly in nixpkgs, it would be desirable to have tooling to generate working Nix package sets from build plans generated by `cabal-install` or a specific Stackage snapshot via import-from-derivation.
-Sadly we currently don’t have tooling for this.
+Even though we couldn't use them directly in nixpkgs, it would be desirable to have tooling to generate working Nix package sets from build plans generated by `cabal-install` or a specific Stackage snapshot via import-from-derivation.
+Sadly we currently don't have tooling for this.
 For this you might be interested in the alternative [haskell.nix] framework, which, be warned, is completely incompatible with packages from `haskellPackages`.
 
 <!-- TODO(@maralorn) Link to package set generation docs in the contributors guide below. -->
@@ -162,7 +162,7 @@ and `version` from Hackage.
 : Hash to use for the default case of `src`.
 
 `sourceRoot`, `setSourceRoot`
-: Passed to `stdenv.mkDerivation`; see [“Variables controlling the unpack phase”](#variables-controlling-the-unpack-phase).
+: Passed to `stdenv.mkDerivation`; see [Variables controlling the unpack phase](#variables-controlling-the-unpack-phase).
 
 `revision`
 : Revision number of the updated cabal file to fetch from Hackage.
@@ -203,7 +203,7 @@ These will also be set inside the [development environment defined by the `passt
 `doInstallIntermediates`
 : Whether to install intermediate build products (files written to `dist/build` by GHC during the build process).
   With `enableSeparateIntermediatesOutput`, these files are instead installed to [a separate `intermediates` output.][multiple-outputs] The output can then be passed into a future build of the same package with the `previousIntermediates` argument to support incremental builds.
-  See [“Incremental builds”](#haskell-incremental-builds) for more information.
+  See [Incremental builds](#haskell-incremental-builds) for more information.
   Defaults to `false`.
 
 `dontConvertCabalFileToUnix`
@@ -311,7 +311,7 @@ These will also be set inside the [development environment defined by the `passt
 
 `enableSeparateIntermediatesOutput`
 : When `doInstallIntermediates` is true, whether to install intermediate build products to a separate `intermediates` output.
-  See [“Incremental builds”](#haskell-incremental-builds) for more information.
+  See [Incremental builds](#haskell-incremental-builds) for more information.
   Defaults to `false`.
 
 `allowInconsistentDependencies`
@@ -326,7 +326,7 @@ These will also be set inside the [development environment defined by the `passt
 
 `previousIntermediates`
 : If non-null, intermediate build artifacts are copied from this input to `dist/build` before performing compiling.
-  See [“Incremental builds”](#haskell-incremental-builds) for more information.
+  See [Incremental builds](#haskell-incremental-builds) for more information.
   Defaults to `null`.
 
 `buildTarget`
@@ -422,7 +422,7 @@ See the [Meta-attributes section](#chap-meta) for their documentation.
 The basic idea is to first perform a full build of the package in question, save its intermediate build products for later, and then copy those build products into the build directory of an incremental build performed later.
 Then, GHC will use those build artifacts to avoid recompiling unchanged modules.
 
-For more detail on how to store and use incremental build products, see [Gabriella Gonzalez’ blog post “Nixpkgs support for incremental Haskell builds”.][incremental-builds] motivation behind this feature.
+For more detail on how to store and use incremental build products, see [Gabriella Gonzalez's blog post "Nixpkgs support for incremental Haskell builds".][incremental-builds] motivation behind this feature.
 
 An incremental build for [the `turtle` package][turtle] can be performed like so:
 
@@ -490,7 +490,7 @@ However, `cabal-install` will work as expected if in `PATH` (e.g. when installed
 A declarative and pure way of adding arbitrary development tools is provided via [`shellFor`](#haskell-shellFor).
 
 When using `cabal-install` for dependency resolution you need to be a bit careful to achieve build purity.
-`cabal-install` will find and use all dependencies installed from the packages `env` via Nix, but it will also consult Hackage to potentially download and compile dependencies if it can’t find a valid build plan locally.
+`cabal-install` will find and use all dependencies installed from the packages `env` via Nix, but it will also consult Hackage to potentially download and compile dependencies if it can't find a valid build plan locally.
 To prevent this you can either never run `cabal update`, remove the cabal database from your `~/.cabal` folder or run `cabal` with `--offline`.
 Note though, that for some usecases `cabal2nix` needs the local Hackage db.
 
@@ -648,7 +648,7 @@ haskellPackages.nix-tree.override { brick = haskellPackages.brick_0_67; }
 
 <!-- TODO(@sternenseemann): This belongs in the next section
 One common problem you may run into with such an override is the build failing
-with “abort because of serious configure-time warning from Cabal”. When scrolling
+with "abort because of serious configure-time warning from Cabal". When scrolling
 up, you'll usually notice that Cabal noticed that more than one versions of the same
 package was present in the dependency graph. This typically causes a later compilation
 failure (the error message `haskellPackages.mkDerivation` produces tries to save
@@ -1080,7 +1080,7 @@ You may want to…
 
 - …enable profiling globally so that you can build a project you are working on with profiling ability giving you insight in the time spent across your code and code you depend on using [GHC's profiling feature][profiling].
 
-- …disable profiling (globally) to reduce the time spent building the profiling versions of libraries which a significant amount of build time is spent on (although they are not as expensive as the “normal” build of a Haskell library).
+- …disable profiling (globally) to reduce the time spent building the profiling versions of libraries which a significant amount of build time is spent on (although they are not as expensive as the "normal" build of a Haskell library).
 
 ::: {.note}
 The method described below affects the build of all libraries in the respective Haskell package set as well as GHC.
diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
index 63c4a014c5e8..b0d7d004442a 100644
--- a/doc/languages-frameworks/perl.section.md
+++ b/doc/languages-frameworks/perl.section.md
@@ -33,7 +33,7 @@ If you are always using the script in places where `nix-shell` is available, you
 ## Packaging Perl programs {#ssec-perl-packaging}
 
 Nixpkgs provides a function `buildPerlPackage`, a generic package builder function for any Perl package that has a standard `Makefile.PL`.
-It’s implemented in [pkgs/development/perl-modules/generic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic).
+It's implemented in [pkgs/development/perl-modules/generic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic).
 
 Perl packages from CPAN are defined in [pkgs/top-level/perl-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix) rather than `pkgs/all-packages.nix`.
 Most Perl packages are so straight-forward to build that they are defined here directly, rather than having a separate function for each package called from `perl-packages.nix`.
@@ -53,7 +53,7 @@ Here is an example of the former:
 }
 ```
 
-Note the use of `mirror://cpan/`, and the `pname` and `version` in the URL definition to ensure that the `pname` attribute is consistent with the source that we’re actually downloading.
+Note the use of `mirror://cpan/`, and the `pname` and `version` in the URL definition to ensure that the `pname` attribute is consistent with the source that we're actually downloading.
 Perl packages are made available in `all-packages.nix` through the variable `perlPackages`.
 For instance, if you have a package that needs `ClassC3`, you would typically write
 
@@ -115,7 +115,7 @@ buildPerlPackage rec {
 ```
 
 Dependencies on other Perl packages can be specified in the `buildInputs` and `propagatedBuildInputs` attributes.
-If something is exclusively a build-time dependency, use `buildInputs`; if it’s (also) a runtime dependency, use `propagatedBuildInputs`.
+If something is exclusively a build-time dependency, use `buildInputs`; if it's (also) a runtime dependency, use `propagatedBuildInputs`.
 For instance, this builds a Perl module that has runtime dependencies on a bunch of other modules:
 
 ```nix
diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
index 04ede3082e78..0f4d02e26f1d 100644
--- a/doc/languages-frameworks/php.section.md
+++ b/doc/languages-frameworks/php.section.md
@@ -141,7 +141,7 @@ Example of building `composer` with additional extensions:
 ### Overriding PHP packages {#ssec-php-user-guide-overriding-packages}
 
 `php-packages.nix` form a scope, allowing us to override the packages defined within.
-For example, to apply a patch to a `mysqlnd` extension, you can pass an overlay-style function to `php`’s `packageOverrides` argument:
+For example, to apply a patch to a `mysqlnd` extension, you can pass an overlay-style function to `php`'s `packageOverrides` argument:
 
 ```nix
 php.override {
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index ea548098b83d..d71bf5f33b92 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1940,7 +1940,7 @@ final: prev: {
 }
 ```
 
-### How to use Intel’s MKL with numpy and scipy? {#how-to-use-intels-mkl-with-numpy-and-scipy}
+### How to use Intel's MKL with numpy and scipy? {#how-to-use-intels-mkl-with-numpy-and-scipy}
 
 MKL can be configured using an overlay.
 See the section "[Using overlays to configure alternatives](#sec-overlays-alternatives-blas-lapack)".
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 0190fc3b753c..3f7c0b01abc3 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -19,7 +19,7 @@ The `swift` package also provides the `swift` command, with some caveats:
 ## Module search paths {#ssec-swift-module-search-paths}
 
 The Swift compiler executables are patched to find the C and C++ standard libraries associated with its target platform, but they are not wrapped.
-They will not find your application’s dependencies automatically in the Nix store.
+They will not find your application's dependencies automatically in the Nix store.
 Your build system is expected to handle this for you.
 
 SwiftPM provides a hook that scans the `buildInputs` of your package derivation for specific directories where the Swift modules are placed by convention.
@@ -238,7 +238,7 @@ This essentially runs: `swift test -c release`
 
 ### Installing packages {#ssec-swiftpm-install-phase}
 
-SwiftPM provides a default install phase that installs any products specified in your package’s `Package.swift`.
+SwiftPM provides a default install phase that installs any products specified in your package's `Package.swift`.
 If your package does not specify any products, which is not uncommon, you will have to manually install them to `out`.
 To disable the SwiftPM install phase, include the following in your derivation:
 
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 3ca732d90db8..14375d640c0a 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -83,7 +83,7 @@ The resulting package can be added to `packageOverrides` in `~/.nixpkgs/config.n
 
 After that you can install your special grafted `myVim` or `myNeovim` packages.
 
-### What if your favourite Vim plugin isn’t already packaged? {#what-if-your-favourite-vim-plugin-isnt-already-packaged}
+### What if your favourite Vim plugin isn't already packaged? {#what-if-your-favourite-vim-plugin-isnt-already-packaged}
 
 If one of your favourite plugins isn't packaged, you can package it yourself:
 
diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index d2a9b536d6d9..5850dca45c08 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -8,9 +8,9 @@ Most kernels packaged in Nixpkgs are built that way, and it will also generate k
 [`pkgs.linuxManualConfig`](https://github.com/NixOS/nixpkgs/blob/d77bda728d5041c1294a68fb25c79e2d161f62b9/pkgs/os-specific/linux/kernel/build.nix) requires a complete configuration to be passed.
 It has fewer additional features than `pkgs.buildLinux`, which provides common configuration values and exposes the `features` attribute, as explained below.
 
-Both functions have an argument `kernelPatches` which should be a list of `{name, patch, extraConfig}` attribute sets, where `name` is the name of the patch (which is included in the kernel’s `meta.description` attribute), `patch` is the patch itself (possibly compressed), and `extraConfig` (optional) is a string specifying extra options to be concatenated to the kernel configuration file (`.config`).
+Both functions have an argument `kernelPatches` which should be a list of `{name, patch, extraConfig}` attribute sets, where `name` is the name of the patch (which is included in the kernel's `meta.description` attribute), `patch` is the patch itself (possibly compressed), and `extraConfig` (optional) is a string specifying extra options to be concatenated to the kernel configuration file (`.config`).
 
-The kernel derivation created with `pkgs.buildLinux` exports an attribute `features` specifying whether optional functionality is or isn’t enabled.
+The kernel derivation created with `pkgs.buildLinux` exports an attribute `features` specifying whether optional functionality is or isn't enabled.
 This is used in NixOS to implement kernel-specific behaviour.
 
 If you are using a kernel packaged in Nixpkgs, you can customize it by overriding its arguments.
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index f351d978aef8..8bac37cd9e2e 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -148,7 +148,7 @@ Only nine dependency types matter in practice:
 
 #### Possible dependency types {#possible-dependency-types}
 
-| Dependency type   | Dependency’s host platform | Dependency’s target platform |
+| Dependency type   | Dependency's host platform | Dependency's target platform |
 |-------------------|----------------------------|------------------------------|
 | `build → *`       | `build`                    | (none)                       |
 | `build → build`   | `build`                    | `build`                      |
@@ -270,7 +270,7 @@ For instance, the following invocation fetches the pre-built cross-compiled GCC
 $ nix-build '<nixpkgs>' -A pkgsCross.raspberryPi.hello
 ```
 
-#### What if my package’s build system needs to build a C program to be run under the build environment? {#cross-qa-build-c-program-in-build-environment}
+#### What if my package's build system needs to build a C program to be run under the build environment? {#cross-qa-build-c-program-in-build-environment}
 
 Add the following to your `mkDerivation` invocation.
 
@@ -278,7 +278,7 @@ Add the following to your `mkDerivation` invocation.
 { depsBuildBuild = [ buildPackages.stdenv.cc ]; }
 ```
 
-#### My package’s testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}
+#### My package's testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}
 
 Add the following to your `mkDerivation` invocation.
 
@@ -457,7 +457,7 @@ Conversely if one wishes to cross compile "faster", with a "Canadian Cross" boot
 
 
 ::: {.note}
-It is much better to refer to `buildPackages` than `targetPackages`, or more broadly package sets that do not mention “target”.
+It is much better to refer to `buildPackages` than `targetPackages`, or more broadly package sets that do not mention "target".
 There are three reasons for this.
 
 First, it is because bootstrapping stages do not have a unique `targetPackages`.
@@ -478,5 +478,5 @@ Because of the other problems, and because of these innate disadvantages, compil
 
 ::: {.note}
 If one explores Nixpkgs, they will see derivations with names like `gccCross`.
-Such `*Cross` derivations is a holdover from before we properly distinguished between the host and target platforms—the derivation with “Cross” in the name covered the `build = host != target` case, while the other covered the `host = target`, with build platform the same or not based on whether one was using its `.__spliced.buildHost` or `.__spliced.hostTarget`.
+Such `*Cross` derivations is a holdover from before we properly distinguished between the host and target platforms—the derivation with "Cross" in the name covered the `build = host != target` case, while the other covered the `host = target`, with build platform the same or not based on whether one was using its `.__spliced.buildHost` or `.__spliced.hostTarget`.
 :::
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 291640fca50b..e7f13a28153a 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -20,7 +20,7 @@ For instance, the GNU Hello package has a `meta` declaration like this:
 ```
 
 Meta-attributes are not passed to the builder of the package.
-Thus, a change to a meta-attribute doesn’t trigger a recompilation of the package.
+Thus, a change to a meta-attribute doesn't trigger a recompilation of the package.
 
 ## Standard meta-attributes {#sec-standard-meta-attributes}
 
@@ -61,7 +61,7 @@ Used to specify that a package is not going to receive updates that are not in t
 
 ### `homepage` {#var-meta-homepage}
 
-The package’s homepage.
+The package's homepage.
 Example: `https://www.gnu.org/software/hello/manual/`
 
 ### `donationPage` {#var-meta-donationPage}
@@ -110,7 +110,7 @@ For details, see [Source provenance](#sec-meta-sourceProvenance).
 
 A list of the maintainers of this Nix expression.
 Maintainers are defined in [`nixpkgs/maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix).
-There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled “maintainers: add alice” in the same pull request, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`.
+There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled "maintainers: add alice" in the same pull request, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`.
 
 ### `teams` {#var-meta-teams}
 
@@ -196,7 +196,7 @@ Note that this does not affect whether reverse dependencies of the package are b
 
 ### `broken` {#var-meta-broken}
 
-If set to `true`, the package is marked as "broken", meaning that it won’t show up in [search.nixos.org](https://search.nixos.org/packages), and cannot be built or installed unless [explicitly allowed](#sec-allow-broken).
+If set to `true`, the package is marked as "broken", meaning that it won't show up in [search.nixos.org](https://search.nixos.org/packages), and cannot be built or installed unless [explicitly allowed](#sec-allow-broken).
 Such unconditionally-broken packages should be removed from Nixpkgs eventually unless they are fixed.
 
 The value of this attribute can depend on a package's arguments, including `stdenv`.
@@ -306,7 +306,7 @@ lib.licenses.PLUS lib.licenses.cddl
 
 ### Generic Licenses {#sec-meta-license-generic}
 
-Although it’s typically better to indicate the specific license, the following generic options are also available.
+Although it's typically better to indicate the specific license, the following generic options are also available.
 
 #### `lib.licenses.free`, `"free"` {#lib.licenses.free-free}
 
@@ -315,11 +315,11 @@ Catch-all for free software licenses not listed above.
 #### `lib.licenses.unfreeRedistributable`, `"unfree-redistributable"` {#lib.licenses.unfreeredistributable-unfree-redistributable}
 
 Unfree package that can be redistributed in binary form.
-That is, it’s legal to redistribute the *output* of the derivation.
+That is, it's legal to redistribute the *output* of the derivation.
 This means that the package can be included in the Nixpkgs channel.
 
 Sometimes proprietary software can only be redistributed unmodified.
-Make sure the builder doesn’t actually modify the original binaries; otherwise we’re breaking the license.
+Make sure the builder doesn't actually modify the original binaries; otherwise we're breaking the license.
 For instance, the NVIDIA X11 drivers can be redistributed unmodified, but our builder applies `patchelf` to make them work.
 Thus, its license is `"unfree"` and it cannot be included in the Nixpkgs channel.
 
diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
index 5a5bb9cb785b..cfc19625452a 100644
--- a/doc/stdenv/multiple-output.chapter.md
+++ b/doc/stdenv/multiple-output.chapter.md
@@ -40,7 +40,7 @@ Here you find how to write a derivation that produces multiple outputs.
 
 In nixpkgs there is a framework supporting multiple-output derivations.
 It tries to cover most cases by default behavior.
-You can find the source separated in `<nixpkgs/pkgs/build-support/setup-hooks/multiple-outputs.sh>`; it’s relatively well-readable.
+You can find the source separated in `<nixpkgs/pkgs/build-support/setup-hooks/multiple-outputs.sh>`; it's relatively well-readable.
 The whole machinery is triggered by defining the `outputs` attribute to contain the list of desired output names (strings).
 
 ```nix
@@ -56,19 +56,19 @@ The whole machinery is triggered by defining the `outputs` attribute to contain
 
 Often such a single line is enough.
 For each output an equally named environment variable is passed to the builder and contains the path in nix store for that output.
-Typically you also want to have the main `out` output, as it catches any files that didn’t get elsewhere.
+Typically you also want to have the main `out` output, as it catches any files that didn't get elsewhere.
 
 ::: {.note}
 There is a special handling of the `debug` output, described at [](#stdenv-separateDebugInfo).
 :::
 
-### “Binaries first” {#multiple-output-file-binaries-first-convention}
+### "Binaries first" {#multiple-output-file-binaries-first-convention}
 
 A commonly adopted convention in `nixpkgs` is that executables provided by the package are contained within its first output.
 This convention allows the dependent packages to reference the executables provided by packages in a uniform manner.
 For instance, provided with the knowledge that the `perl` package contains a `perl` executable it can be referenced as `lib.getExe pkgs.perl` (which points to `${pkgs.perl}/bin/perl`) within a Nix derivation that needs to execute a Perl script.
 
-The `glibc` package is a deliberate single exception to the “binaries first” convention.
+The `glibc` package is a deliberate single exception to the "binaries first" convention.
 The `glibc` has `libs` as its first output allowing the libraries provided by `glibc` to be referenced directly (e.g. `${glibc}/lib/ld-linux-x86-64.so.2`).
 The executables provided by `glibc` can be accessed via `lib.getExe' stdenv.cc.libc "ldd"` (which points to `${lib.getBin stdenv.cc.libc}/bin/ldd`).
 
@@ -79,7 +79,7 @@ For instance, third-party executables packaged by Nix are typically patched and
 
 The support code currently recognizes some particular kinds of outputs and either instructs the build system of the package to put files into their desired outputs or it moves the files during the fixup phase.
 Each group of file types has an `outputFoo` variable specifying the output name where they should go.
-If that variable isn’t defined by the derivation writer, it is guessed – a default output name is defined, falling back to other possibilities if the output isn’t defined.
+If that variable isn't defined by the derivation writer, it is guessed – a default output name is defined, falling back to other possibilities if the output isn't defined.
 
 #### `$outputDev` {#outputdev}
 
@@ -126,7 +126,7 @@ They go to `info` or `$outputBin` by default.
 
 ### Common caveats {#sec-multiple-outputs-caveats}
 
-- Some configure scripts don’t like some of the parameters passed by default by the framework, e.g. `--docdir=/foo/bar`.
+- Some configure scripts don't like some of the parameters passed by default by the framework, e.g. `--docdir=/foo/bar`.
   You can disable this by setting `setOutputFlags = false;`.
 
 - The outputs of a single derivation can retain references to each other, but note that circular references are not allowed.
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 55957d9bef68..23bc96ace1cb 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -6,9 +6,9 @@ The Darwin `stdenv` differs from most other ones in Nixpkgs in a few key ways.
 These differences reflect the default assumptions for building software on that platform.
 In many cases, you can ignore these differences because the software you are packaging is already written with them in mind.
 When you do that, write your derivation as normal.
-You don’t have to include any Darwin-specific special cases.
-The easiest way to know whether your derivation requires special handling for Darwin is to write it as if it doesn’t and see if it works.
-If it does, you’re done; skip the rest of this.
+You don't have to include any Darwin-specific special cases.
+The easiest way to know whether your derivation requires special handling for Darwin is to write it as if it doesn't and see if it works.
+If it does, you're done; skip the rest of this.
 
 - Darwin uses Clang by default instead of GCC.
   Packages that refer to `$CC` or `cc` should just work in most cases.
@@ -21,17 +21,17 @@ If it does, you’re done; skip the rest of this.
 - Darwin needs an SDK to build software.
   The SDK provides a default set of frameworks and libraries to build software, most of which are specific to Darwin.
   There are multiple versions of the SDK packages in Nixpkgs, but one is included by default in the `stdenv`.
-  Usually, you don’t have to change or pick a different SDK.
+  Usually, you don't have to change or pick a different SDK.
   When in doubt, use the default.
 - The SDK used by your build can be found using the `DEVELOPER_DIR` environment variable.
-  There are also versions of this variable available when cross-compiling depending on the SDK’s role.
-  The `SDKROOT` variable is also set with the path to the SDK’s libraries and frameworks.
+  There are also versions of this variable available when cross-compiling depending on the SDK's role.
+  The `SDKROOT` variable is also set with the path to the SDK's libraries and frameworks.
   `SDKROOT` is always a sub-folder of `DEVELOPER_DIR`.
 - Darwin includes a platform-specific tool called `xcrun` to help builds locate binaries they need.
   A version of `xcrun` is part of the `stdenv` on Darwin.
   If your package invokes `xcrun` via an absolute path (such as `/usr/bin/xcrun`), you will need to patch the build scripts to use `xcrun` instead.
 
-To reiterate: you usually don’t have to worry about this stuff.
+To reiterate: you usually don't have to worry about this stuff.
 Start with writing your derivation as if everything is already set up for you (because in most cases it already is).
 If you run into issues or failures, continue reading below for how to deal with the most common issues you may encounter.
 
@@ -60,7 +60,7 @@ This is normally a bug in the package or a misconfigured deployment target.
   Note that while the linked documentation is for Objective-C, it is applicable to C and C++ except that you use `__builtin_available` in place of `@available`.
 - If the package intends to require the newer platform (i.e., it does not support running on older versions with reduced functionality), use `darwinMinVersionHook` to set the deployment target to the required version.
   See below for how to use a newer deployment target.
-- If the package actually handles this through some other mechanism (e.g., MoltenVK relies on the running platform’s MSL version), the error can be suppressed.
+- If the package actually handles this through some other mechanism (e.g., MoltenVK relies on the running platform's MSL version), the error can be suppressed.
   To suppress the error, add `-Wno-error=unguarded-availability` to `env.NIX_CFLAGS_COMPILE`.
 
 #### Package requires a non-default SDK or fails to build due to missing frameworks or symbols {#sec-darwin-troubleshooting-using-sdks}
@@ -70,18 +70,18 @@ This can happen when a package requires APIs that are not present in the default
 For example, Metal Performance Shaders were added in macOS 12.
 If the default SDK is 11.3, then a package that requires Metal Performance Shaders will fail to build due to missing frameworks and symbols.
 
-To use a non-default SDK, add it to your derivation’s `buildInputs`.
+To use a non-default SDK, add it to your derivation's `buildInputs`.
 It is not necessary to override the SDK in the `stdenv` nor is it necessary to override the SDK used by your dependencies.
 If your derivation needs a non-default SDK at build time (e.g., for a `depsBuildBuild` compiler), see the cross-compilation documentation for which input you should use.
 
 When determining whether to use a non-default SDK, consider the following:
 
 - Try building your derivation with the default SDK.
-  If it works, you’re done.
+  If it works, you're done.
 - If the package specifies a specific version, use that.
   See below for how to map Xcode version to SDK version.
-- If the package’s documentation indicates it supports optional features on newer SDKs, consider using the SDK that enables those features.
-  If you’re not sure, use the default SDK.
+- If the package's documentation indicates it supports optional features on newer SDKs, consider using the SDK that enables those features.
+  If you're not sure, use the default SDK.
 
 Note: It is possible to have multiple, different SDK versions in your inputs.
 When that happens, the one with the highest version is always used.
@@ -98,11 +98,11 @@ Free Pascal's macOS configuration fixes `-XR` to its `apple-sdk` input; environm
 Select another SDK with `-XR` or `fpc.override { apple-sdk = pkgs.apple-sdk_27; }`.
 When bypassing the packaged configuration (e.g., with `-n`), supply `-XR` explicitly.
 
-#### What is a “deployment target” (or minimum version)? {#sec-darwin-troubleshooting-using-deployment-targets}
+#### What is a "deployment target" (or minimum version)? {#sec-darwin-troubleshooting-using-deployment-targets}
 
-The “deployment target” refers to the minimum version of macOS that is expected to run an application.
-In most cases, the default is fine, and you don’t have to do anything else.
-If you’re not sure, don’t do anything, and that will probably be fine.
+The "deployment target" refers to the minimum version of macOS that is expected to run an application.
+In most cases, the default is fine, and you don't have to do anything else.
+If you're not sure, don't do anything, and that will probably be fine.
 
 Some packages require setting a non-default deployment target (or minimum version) to gain access to certain APIs.
 You do that using the `darwinMinVersionHook`, which takes the deployment target version as a parameter.
@@ -112,7 +112,7 @@ There are primarily two ways to determine the deployment target.
   Use that.
 - The build will fail because an API requires a certain version.
   Use that.
-- In all other cases, you probably don’t need to specify a minimum version.
+- In all other cases, you probably don't need to specify a minimum version.
   The default is usually good enough.
 
 ```nix
@@ -128,7 +128,7 @@ When that happens, the one with the  highest version is always used.
 #### Picking an SDK version {#sec-darwin-troubleshooting-picking-sdk-version}
 
 The following is a list of Xcode versions, the SDK version in Nixpkgs, and the attribute to use to add it.
-Check your package’s documentation (platform support or installation instructions) to find which Xcode or SDK version to use.
+Check your package's documentation (platform support or installation instructions) to find which Xcode or SDK version to use.
 Generally, only the last SDK release for a major version is packaged.
 
 | Xcode version | SDK version | Nixpkgs attribute            |
@@ -148,9 +148,9 @@ On macOS, the `darwinMinVersion` is 14.0, and the `darwinSdkVersion` is 14.4.
 
 #### `xcrun` cannot find a binary {#sec-darwin-troubleshooting-xcrun}
 
-`xcrun` searches `PATH` and the SDK’s toolchain for binaries to run.
+`xcrun` searches `PATH` and the SDK's toolchain for binaries to run.
 If it cannot find a required binary, it will fail.
-When that happens, add the package for that binary to your derivation’s `nativeBuildInputs` (or `nativeCheckInputs` if the failure is happening when running tests).
+When that happens, add the package for that binary to your derivation's `nativeBuildInputs` (or `nativeCheckInputs` if the failure is happening when running tests).
 
 ```nix
 stdenv.mkDerivation {
@@ -168,7 +168,7 @@ stdenv.mkDerivation {
 
 The xcbuild package provides an `xcodebuild` command for packages that really depend on Xcode.
 This replacement is not 100% compatible and may run into some issues, but it is able to build many packages.
-To use `xcodebuild`, add `xcbuildHook` to your package’s `nativeBuildInputs`.
+To use `xcodebuild`, add `xcbuildHook` to your package's `nativeBuildInputs`.
 It will provide a `buildPhase` for your derivation.
 You can use `xcbuildFlags` to specify flags to `xcodebuild` such as the required schema.
 If a schema has spaces in its name, you must set `__structuredAttrs` to `true`.
@@ -223,7 +223,7 @@ If your derivation needs the `iconv` binary, add the `libiconv` package to your
 #### Library install name issues {#sec-darwin-troubleshooting-install-name}
 
 Libraries on Darwin are usually linked with absolute paths.
-This is determined by something called an “install name”, which is resolved at link time.
+This is determined by something called an "install name", which is resolved at link time.
 Sometimes packages will not set this correctly, causing binaries linking to it not to find their libraries at runtime.
 This can be fixed by adding extra linker flags or by using `install_name_tool` to set it in `fixupPhase`.
 
@@ -255,8 +255,8 @@ This can usually be solved by running the tests after the `installPhase` or by u
 
 ##### Setting the install name using `fixDarwinDylibNames` hook {#sec-darwin-troubleshooting-install-name-fixDarwinDylibNames}
 
-If your package has numerous dylibs needing fixed, while it is preferable to fix the issue in the package’s build, you can update them all by adding the `fixDarwinDylibNames` hook to your `nativeBuildInputs`.
-This hook will scan your package’s outputs for dylibs and correct their install names.
+If your package has numerous dylibs needing fixed, while it is preferable to fix the issue in the package's build, you can update them all by adding the `fixDarwinDylibNames` hook to your `nativeBuildInputs`.
+This hook will scan your package's outputs for dylibs and correct their install names.
 Note that if any binaries in your outputs linked those dylibs, you may need to use `install_name_tool` to replace references to them with the correct paths.
 
 #### Propagating an SDK (advanced, compilers-only) {#sec-darwin-troubleshooting-propagating-sdks}
@@ -265,20 +265,20 @@ The SDK is a package, and it can be propagated.
 `darwinMinVersionHook` with a version specified can also be propagated.
 However, most packages should *not* do this.
 The exception is compilers.
-When you propagate an SDK, it becomes part of your derivation’s public API, and changing the SDK or removing it can be a breaking change.
+When you propagate an SDK, it becomes part of your derivation's public API, and changing the SDK or removing it can be a breaking change.
 That is why propagating it is only recommended for compilers.
 
 When authoring a compiler derivation, propagate the SDK only for the ways you expect users to use your compiler.
 Depending on your expected use cases, you may have to do one or all of these.
 
 - Put it in `depsTargetTargetPropagated` when your compiler is expected to be added to `nativeBuildInputs`.
-  That will ensure the SDK is effectively part of the target derivation’s `buildInputs`.
-- If your compiler uses a hook, put it in the hook’s `depsTargetTargetPropagated` instead.
+  That will ensure the SDK is effectively part of the target derivation's `buildInputs`.
+- If your compiler uses a hook, put it in the hook's `depsTargetTargetPropagated` instead.
   The effect should be the same as the above.
-- If your package uses the builder pattern, update your builder to add the SDK to the derivation’s `buildInputs`.
+- If your package uses the builder pattern, update your builder to add the SDK to the derivation's `buildInputs`.
 
-If you’re not sure whether to propagate an SDK, don’t.
-If your package is a compiler or language, and you’re not sure, ask @NixOS/darwin-maintainers for help deciding.
+If you're not sure whether to propagate an SDK, don't.
+If your package is a compiler or language, and you're not sure, ask @NixOS/darwin-maintainers for help deciding.
 
 ### Dealing with `darwin.apple_sdk.frameworks` {#sec-darwin-legacy-frameworks}
 
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 027b29debf93..6fdfb55979e2 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1,8 +1,8 @@
 # The Standard Environment {#chap-stdenv}
 
 The standard build environment in the Nix Packages collection provides an environment for building Unix packages that does a lot of common build tasks automatically.
-In fact, for Unix packages that use the standard `./configure; make; make install` build interface, you don’t need to write a build script at all; the standard environment does everything automatically.
-If `stdenv` doesn’t do what you need automatically, you can easily customise or override the various build phases.
+In fact, for Unix packages that use the standard `./configure; make; make install` build interface, you don't need to write a build script at all; the standard environment does everything automatically.
+If `stdenv` doesn't do what you need automatically, you can easily customise or override the various build phases.
 
 ## Using `stdenv` {#sec-using-stdenv}
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 ```
 
 Many packages have dependencies that are not provided in the standard environment.
-It’s usually sufficient to specify those dependencies in the `buildInputs` attribute:
+It's usually sufficient to specify those dependencies in the `buildInputs` attribute:
 
 ```nix
 stdenv.mkDerivation {
@@ -54,7 +54,7 @@ This attribute ensures that the `bin` subdirectories of these packages appear in
 
 Often it is necessary to override or modify some aspect of the build.
 To make this easier, the standard environment breaks the package build into a number of *phases*, all of which can be overridden or modified individually: unpacking the sources, applying patches, configuring, building, and installing.
-(There are some others; see [](#sec-stdenv-phases).) For instance, a package that doesn’t supply a makefile but instead has to be compiled "manually" could be handled like this:
+(There are some others; see [](#sec-stdenv-phases).) For instance, a package that doesn't supply a makefile but instead has to be compiled "manually" could be handled like this:
 
 ```nix
 stdenv.mkDerivation {
@@ -82,7 +82,7 @@ stdenv.mkDerivation {
 }
 ```
 
-(Note the use of `''`-style string literals, which are very convenient for large multi-line script fragments because they don’t need escaping of `"` and `\`, and because indentation is intelligently removed.)
+(Note the use of `''`-style string literals, which are very convenient for large multi-line script fragments because they don't need escaping of `"` and `\`, and because indentation is intelligently removed.)
 
 There are many other attributes to customise the build.
 These are listed in [](#ssec-stdenv-attributes).
@@ -99,7 +99,7 @@ stdenv.mkDerivation {
 ```
 
 where `stdenv` sets up the environment automatically (e.g. by resetting `PATH` and populating it from build inputs).
-If you want, you can use `stdenv`’s generic builder:
+If you want, you can use `stdenv`'s generic builder:
 
 ```bash
 buildPhase() {
@@ -295,19 +295,19 @@ For more complex cases, like libraries linked into an executable which is then e
 
 ### Reference {#ssec-stdenv-dependencies-reference}
 
-As described in the Nix manual, almost any `*.drv` store path in a derivation’s attribute set will induce a dependency on that derivation.
+As described in the Nix manual, almost any `*.drv` store path in a derivation's attribute set will induce a dependency on that derivation.
 `mkDerivation`, however, takes a few attributes intended to include all the dependencies of a package.
 This is done both for structure and consistency, but also so that certain other setup can take place.
 For example, certain dependencies need their bin directories added to the `PATH`.
 That is built-in, but other setup is done via a pluggable mechanism that works in conjunction with these dependency attributes.
 See [](#ssec-setup-hooks) for details.
 
-Dependencies can be broken down along these axes: their host and target platforms relative to the new derivation’s.
+Dependencies can be broken down along these axes: their host and target platforms relative to the new derivation's.
 The platform distinctions are motivated by cross compilation; see [](#chap-cross) for exactly what each platform means.
 [^footnote-stdenv-ignored-build-platform] But even if one is not cross compiling, the platforms imply whether a dependency is needed at run-time or build-time.
 
 The extension of `PATH` with dependencies, alluded to above, proceeds according to the relative platforms alone.
-The process is carried out only for dependencies whose host platform matches the new derivation’s build platform i.e. dependencies which run on the platform where the new derivation will be built.[^footnote-stdenv-native-dependencies-in-path]
+The process is carried out only for dependencies whose host platform matches the new derivation's build platform i.e. dependencies which run on the platform where the new derivation will be built.[^footnote-stdenv-native-dependencies-in-path]
 For each dependency \<dep\> of those dependencies, `dep/bin`, if present, is added to the `PATH` environment variable.
 
 ### Dependency propagation {#ssec-stdenv-dependencies-propagated}
@@ -349,7 +349,7 @@ foo
 
 Dependency propagation takes cross compilation into account, meaning that dependencies that cross platform boundaries are properly adjusted.
 
-To determine the exact rules for dependency propagation, we start by assigning to each dependency a couple of ternary numbers (`-1` for `build`, `0` for `host`, and `1` for `target`) representing its [dependency type](#possible-dependency-types), which captures how its host and target platforms are each "offset" from the depending derivation’s host and target platforms.
+To determine the exact rules for dependency propagation, we start by assigning to each dependency a couple of ternary numbers (`-1` for `build`, `0` for `host`, and `1` for `target`) representing its [dependency type](#possible-dependency-types), which captures how its host and target platforms are each "offset" from the depending derivation's host and target platforms.
 The following table summarize the different combinations that can be obtained:
 
 | Dependency type   | attribute name      | offset   | typical purpose                               |
@@ -361,12 +361,12 @@ The following table summarize the different combinations that can be obtained:
 | `host → target`   | `buildInputs`       | `0, 1`   | libraries                                     |
 | `target → target` | `depsTargetTarget`  | `1, 1`   | stdlibs to run on target                      |
 
-Algorithmically, we traverse propagated inputs, accumulating every propagated dependency’s propagated dependencies and adjusting them to account for the “shift in perspective” described by the current dependency’s platform offsets.
+Algorithmically, we traverse propagated inputs, accumulating every propagated dependency's propagated dependencies and adjusting them to account for the "shift in perspective" described by the current dependency's platform offsets.
 This results in a sort of transitive closure of the dependency relation, with the offsets being approximately summed when two dependency links are combined.
 We also prune transitive dependencies whose combined offsets go out-of-bounds, which can be viewed as a filter over that transitive closure removing dependencies that are blatantly absurd.
 
 We can define the process precisely with [Natural Deduction](https://en.wikipedia.org/wiki/Natural_deduction) using the inference rules below.
-This probably seems a bit obtuse, but so is the bash code that actually implements it! [^footnote-stdenv-find-inputs-location] They’re confusing in very different ways so… hopefully if something doesn’t make sense in one presentation, it will in the other!
+This probably seems a bit obtuse, but so is the bash code that actually implements it! [^footnote-stdenv-find-inputs-location] They're confusing in very different ways so… hopefully if something doesn't make sense in one presentation, it will in the other!
 
 **Definitions:**
 
@@ -446,88 +446,88 @@ let f(h, h + 1, i) = i + (if i <= 0 then h else h)
 let f(h, h + 1, i) = i + h
 ```
 
-This is where “sum-like” comes in from above: We can just sum all of the host offsets to get the host offset of the transitive dependency.
-The target offset is the transitive dependency is the host offset + 1, just as it was with the dependencies composed to make this transitive one; it can be ignored as it doesn’t add any new information.
+This is where "sum-like" comes in from above: We can just sum all of the host offsets to get the host offset of the transitive dependency.
+The target offset is the transitive dependency is the host offset + 1, just as it was with the dependencies composed to make this transitive one; it can be ignored as it doesn't add any new information.
 
 Because of the bounds checks, the uncommon cases are `h = t` (`depsBuildBuild`, etc) and `h + 2 = t` (`depsBuildTarget`).
 
-In the former case, the motivation for `mapOffset` is that since its host and target platforms are the same, no transitive dependency of it should be able to “discover” an offset greater than its reduced target offsets.
-`mapOffset` effectively “squashes” all its transitive dependencies’ offsets so that none will ever be greater than the target offset of the original `h = t` package.
+In the former case, the motivation for `mapOffset` is that since its host and target platforms are the same, no transitive dependency of it should be able to "discover" an offset greater than its reduced target offsets.
+`mapOffset` effectively "squashes" all its transitive dependencies' offsets so that none will ever be greater than the target offset of the original `h = t` package.
 
 In the other case, `h + 1` (0) is skipped over between the host (-1) and target (1) offsets.
-Instead of squashing the offsets, we need to “rip” them apart so no transitive dependency’s offset is 0.
+Instead of squashing the offsets, we need to "rip" them apart so no transitive dependency's offset is 0.
 
-Overall, the unifying theme here is that propagation shouldn’t be introducing transitive dependencies involving platforms the depending package is unaware of.
-\[One can imagine the depending package asking for dependencies with the platforms it knows about; other platforms it doesn’t know how to ask for.
+Overall, the unifying theme here is that propagation shouldn't be introducing transitive dependencies involving platforms the depending package is unaware of.
+\[One can imagine the depending package asking for dependencies with the platforms it knows about; other platforms it doesn't know how to ask for.
 The platform description in that scenario is a kind of unforgeable capability.\]
 The offset bounds checking and definition of `mapOffset` together ensure that this is the case.
-Discovering a new offset is discovering a new platform, and since those platforms weren’t in the derivation “spec” of the needing package, they cannot be relevant.
+Discovering a new offset is discovering a new platform, and since those platforms weren't in the derivation "spec" of the needing package, they cannot be relevant.
 From a capability perspective, we can imagine that the host and target platforms of a package are the capabilities a package requires, and the depending package must provide the capability to the dependency.
 
 #### Variables specifying dependencies {#variables-specifying-dependencies}
 
 ##### `depsBuildBuild` {#var-stdenv-depsBuildBuild}
 
-A list of dependencies whose host and target platforms are the new derivation’s build platform.
+A list of dependencies whose host and target platforms are the new derivation's build platform.
 These are programs and libraries used at build time that produce programs and libraries also used at build time.
-If the dependency doesn’t care about the target platform (i.e. isn’t a compiler or similar tool), put it in `nativeBuildInputs` instead.
+If the dependency doesn't care about the target platform (i.e. isn't a compiler or similar tool), put it in `nativeBuildInputs` instead.
 The most common use of this `buildPackages.stdenv.cc` (the compiler for `buildPackages`, which means that it's from the package set `buildPackages.buildPackages = pkgsBuildBuild`), the default C compiler for this role.
 That example crops up more than one might think in old commonly used C libraries.
 
 Since these packages are able to be run at build-time, they are always added to the `PATH`, as described above.
-But since these packages are only guaranteed to be able to run then, they shouldn’t persist as run-time dependencies.
-This isn’t currently enforced, but could be in the future.
+But since these packages are only guaranteed to be able to run then, they shouldn't persist as run-time dependencies.
+This isn't currently enforced, but could be in the future.
 
 ##### `nativeBuildInputs` {#var-stdenv-nativeBuildInputs}
 
-A list of dependencies whose host platform is the new derivation’s build platform, and target platform is the new derivation’s host platform.
+A list of dependencies whose host platform is the new derivation's build platform, and target platform is the new derivation's host platform.
 These are programs and libraries used at build-time that, if they are a compiler or similar tool, produce code to run at run-time—i.e. tools used to build the new derivation.
-If the dependency doesn’t care about the target platform (i.e. isn’t a compiler or similar tool), put it here, rather than in `depsBuildBuild` or `depsBuildTarget`.
+If the dependency doesn't care about the target platform (i.e. isn't a compiler or similar tool), put it here, rather than in `depsBuildBuild` or `depsBuildTarget`.
 This could be called `depsBuildHost`, but `nativeBuildInputs` is used for historical continuity.
 
 Since these packages are able to be run at build-time, they are added to the `PATH`, as described above.
-But since these packages are only guaranteed to be able to run then, they shouldn’t persist as run-time dependencies.
-This isn’t currently enforced, but could be in the future.
+But since these packages are only guaranteed to be able to run then, they shouldn't persist as run-time dependencies.
+This isn't currently enforced, but could be in the future.
 
 ##### `depsBuildTarget` {#var-stdenv-depsBuildTarget}
 
-A list of dependencies whose host platform is the new derivation’s build platform, and target platform is the new derivation’s target platform.
+A list of dependencies whose host platform is the new derivation's build platform, and target platform is the new derivation's target platform.
 These are programs used at build time that produce code to run with code produced by the depending package.
 Most commonly, these are tools used to build the runtime or standard library that the currently-being-built compiler will inject into any code it compiles.
-In many cases, the currently-being-built-compiler is itself employed for that task, but when that compiler won’t run (i.e. its build and host platform differ) this is not possible.
+In many cases, the currently-being-built-compiler is itself employed for that task, but when that compiler won't run (i.e. its build and host platform differ) this is not possible.
 Other times, the compiler relies on some other tool, like binutils, that is always built separately so that the dependency is unconditional.
 
-This is a somewhat confusing concept to wrap one’s head around, and for good reason.
+This is a somewhat confusing concept to wrap one's head around, and for good reason.
 As the only dependency type where the platform offsets, `-1` and `1`, are not adjacent integers, it requires thinking of a bootstrapping stage *two* away from the current one.
 It and its use-case go hand in hand and are both considered poor form: try to not need this sort of dependency, and try to avoid building standard libraries and runtimes in the same derivation as the compiler produces code using them.
 Instead strive to build those like a normal library, using the newly-built compiler just as a normal library would.
 In short, do not use this attribute unless you are packaging a compiler and are sure it is needed.
 
 Since these packages are able to run at build time, they are added to the `PATH`, as described above.
-But since these packages are only guaranteed to be able to run then, they shouldn’t persist as run-time dependencies.
-This isn’t currently enforced, but could be in the future.
+But since these packages are only guaranteed to be able to run then, they shouldn't persist as run-time dependencies.
+This isn't currently enforced, but could be in the future.
 
 ##### `depsHostHost` {#var-stdenv-depsHostHost}
 
-A list of dependencies whose host and target platforms match the new derivation’s host platform.
+A list of dependencies whose host and target platforms match the new derivation's host platform.
 In practice, this would usually be tools used by compilers for macros or a metaprogramming system, or libraries used by the macros or metaprogramming code itself.
-It’s always preferable to use a `depsBuildBuild` dependency in the derivation being built over a `depsHostHost` on the tool doing the building for this purpose.
+It's always preferable to use a `depsBuildBuild` dependency in the derivation being built over a `depsHostHost` on the tool doing the building for this purpose.
 
 ##### `buildInputs` {#var-stdenv-buildInputs}
 
-A list of dependencies whose host platform and target platform match the new derivation’s.
+A list of dependencies whose host platform and target platform match the new derivation's.
 This would be called `depsHostTarget` but for historical continuity.
-If the dependency doesn’t care about the target platform (i.e. isn’t a compiler or similar tool), put it here, rather than in `depsBuildBuild`.
+If the dependency doesn't care about the target platform (i.e. isn't a compiler or similar tool), put it here, rather than in `depsBuildBuild`.
 
-These are often programs and libraries used by the new derivation at *run*-time, but that isn’t always the case.
+These are often programs and libraries used by the new derivation at *run*-time, but that isn't always the case.
 For example, the machine code in a statically-linked library is only used at run-time, but the derivation containing the library is only needed at build-time.
 Even in the dynamic case, the library may also be needed at build-time to appease the linker.
 
 ##### `depsTargetTarget` {#var-stdenv-depsTargetTarget}
 
-A list of dependencies whose host platform matches the new derivation’s target platform.
+A list of dependencies whose host platform matches the new derivation's target platform.
 These are packages that run on the target platform, e.g. the standard library or run-time deps of standard library that a compiler insists on knowing about.
-It’s poor form in almost all cases for a package to depend on another from a future stage \[future stage corresponding to positive offset\].
+It's poor form in almost all cases for a package to depend on another from a future stage \[future stage corresponding to positive offset\].
 Do not use this attribute unless you are packaging a compiler and are sure it is needed.
 
 ##### `depsBuildBuildPropagated` {#var-stdenv-depsBuildBuildPropagated}
@@ -701,14 +701,14 @@ There are a number of variables that control what phases are executed and in wha
 
 Specifies the phases.
 You can change the order in which phases are executed, or add new phases, by setting this variable.
-If it’s not set, the default value is used, which is `$prePhases unpackPhase patchPhase $preConfigurePhases configurePhase $preBuildPhases buildPhase checkPhase $preInstallPhases installPhase fixupPhase installCheckPhase $preDistPhases distPhase $postPhases`.
+If it's not set, the default value is used, which is `$prePhases unpackPhase patchPhase $preConfigurePhases configurePhase $preBuildPhases buildPhase checkPhase $preInstallPhases installPhase fixupPhase installCheckPhase $preDistPhases distPhase $postPhases`.
 
 The elements of `phases` must not contain spaces.
 If `phases` is specified as a Nix Language attribute, it should be specified as lists instead of strings.
 The same rules apply to the `*Phases` variables.
 
 It is discouraged to set this variable, as it is easy to miss some important functionality hidden in some of the less obvious phases (like `fixupPhase` which patches the shebang of scripts).
-Usually, if you just want to add a few phases, it’s more convenient to set one of the `*Phases` variables below.
+Usually, if you just want to add a few phases, it's more convenient to set one of the `*Phases` variables below.
 
 ##### `prePhases` {#var-stdenv-prePhases}
 
@@ -1005,7 +1005,7 @@ Thus you should set
 
 in the derivation to enable checks.
 The exception is cross compilation.
-Cross compiled builds never run tests, no matter how `doCheck` is set, as the newly-built program won’t run on the platform used to build it.
+Cross compiled builds never run tests, no matter how `doCheck` is set, as the newly-built program won't run on the platform used to build it.
 
 ##### `makeFlags` / `makeFlagsArray` / `makefile` {#makeflags-makeflagsarray-makefile}
 
@@ -1104,12 +1104,12 @@ By default, they are.
 
 ##### `dontStripHost` {#var-stdenv-dontStripHost}
 
-Like `dontStrip`, but only affects the `strip` command targeting the package’s host platform.
+Like `dontStrip`, but only affects the `strip` command targeting the package's host platform.
 Useful when supporting cross compilation, but otherwise feel free to ignore.
 
 ##### `dontStripTarget` {#var-stdenv-dontStripTarget}
 
-Like `dontStrip`, but only affects the `strip` command targeting the packages’ target platform.
+Like `dontStrip`, but only affects the `strip` command targeting the packages' target platform.
 Useful when supporting cross compilation, but otherwise feel free to ignore.
 
 ##### `dontMoveSbin` {#var-stdenv-dontMoveSbin}
@@ -1120,13 +1120,13 @@ By default, they are.
 ##### `stripAllList` {#var-stdenv-stripAllList}
 
 List of directories to search for libraries and executables from which *all* symbols should be stripped.
-By default, it’s empty.
+By default, it's empty.
 Stripping all symbols is risky, since it may remove not just debug symbols but also ELF information necessary for normal execution.
 
 ##### `stripAllListTarget` {#var-stdenv-stripAllListTarget}
 
-Like `stripAllList`, but only applies to packages’ target platform.
-By default, it’s empty.
+Like `stripAllList`, but only applies to packages' target platform.
+By default, it's empty.
 Useful when supporting cross compilation.
 
 ##### `stripAllFlags` {#var-stdenv-stripAllFlags}
@@ -1141,8 +1141,8 @@ It defaults to `lib lib32 lib64 libexec bin sbin`.
 
 ##### `stripDebugListTarget` {#var-stdenv-stripDebugListTarget}
 
-Like `stripDebugList`, but only applies to packages’ target platform.
-By default, it’s empty.
+Like `stripDebugList`, but only applies to packages' target platform.
+By default, it's empty.
 Useful when supporting cross compilation.
 
 ##### `stripDebugFlags` {#var-stdenv-stripDebugFlags}
@@ -1185,7 +1185,7 @@ See [](#patch-shebangs.sh) on how patching shebangs works.
 
 ##### `dontPruneLibtoolFiles` {#var-stdenv-dontPruneLibtoolFiles}
 
-If set, libtool `.la` files associated with shared libraries won’t have their `dependency_libs` field cleared.
+If set, libtool `.la` files associated with shared libraries won't have their `dependency_libs` field cleared.
 
 ##### `forceShare` {#var-stdenv-forceShare}
 
@@ -1210,7 +1210,7 @@ Hook executed at the end of the fixup phase.
 
 If set to `true`, the standard environment will enable debug information in C/C++ builds.
 After installation, the debug information will be separated from the executables and stored in the output named `debug`.
-(This output is enabled automatically; you don’t need to set the `outputs` attribute explicitly.) To be precise, the debug information is stored in `debug/lib/debug/.build-id/XX/YYYY…`, where \<XXYYYY…\> is the \<build ID\> of the binary — a SHA-1 hash of the contents of the binary.
+(This output is enabled automatically; you don't need to set the `outputs` attribute explicitly.) To be precise, the debug information is stored in `debug/lib/debug/.build-id/XX/YYYY…`, where \<XXYYYY…\> is the \<build ID\> of the binary — a SHA-1 hash of the contents of the binary.
 Debuggers like GDB use the build ID to look up the separated debug information.
 
 :::{.example #ex-gdb-debug-symbols-socat}
@@ -1282,7 +1282,7 @@ Thus you should set
 
 in the derivation to enable install checks.
 The exception is cross compilation.
-Cross compiled builds never run tests, no matter how `doInstallCheck` is set, as the newly-built program won’t run on the platform used to build it.
+Cross compiled builds never run tests, no matter how `doInstallCheck` is set, as the newly-built program won't run on the platform used to build it.
 
 ##### `installCheckTarget` {#var-stdenv-installCheckTarget}
 
@@ -1390,7 +1390,7 @@ If dependencies should be resolved at runtime, use `--suffix` to append fallback
 `makeBinaryWrapper` refuses a `--prefix` or `--suffix` value that would introduce an empty segment (an empty value, or a leading, trailing or doubled separator), because many `PATH`-like variables interpret an empty segment as the current directory.
 For variables where an empty segment is useful and safe, such as `LUA_PATH` where `;;` stands for the default search path, use `--prefix-unchecked` or `--suffix-unchecked` instead.
 
-There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
+There's many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
 
 `wrapProgram` is a convenience function you probably want to use most of the time, implemented by both `makeWrapper` and `makeBinaryWrapper`.
 
@@ -1558,21 +1558,21 @@ That allows the downstream dependency to merely specify its dependencies, and le
 No boilerplate mirroring the list of dependencies is needed.
 
 The setup hook mechanism is a bit of a sledgehammer though: a powerful feature with a broad and indiscriminate area of effect.
-The combination of its power and implicit use may be expedient, but isn’t without costs.
-Nix itself is unchanged, but the spirit of added dependencies being effect-free is violated even if the latter isn’t.
-For example, if a derivation path is mentioned more than once, Nix itself doesn’t care and makes sure the dependency derivation is already built just the same—depending is just needing something to exist, and needing is idempotent.
+The combination of its power and implicit use may be expedient, but isn't without costs.
+Nix itself is unchanged, but the spirit of added dependencies being effect-free is violated even if the latter isn't.
+For example, if a derivation path is mentioned more than once, Nix itself doesn't care and makes sure the dependency derivation is already built just the same—depending is just needing something to exist, and needing is idempotent.
 However, a dependency specified twice will have its setup hook run twice, and that could easily change the build environment (though a well-written setup hook will therefore strive to be idempotent so this is in fact not observable).
 More broadly, setup hooks are anti-modular in that multiple dependencies, whether the same or different, should not interfere and yet their setup hooks may well do so.
 
 The most typical use of the setup hook is actually to add other hooks which are then run (i.e. after all the setup hooks) on each dependency.
-For example, the C compiler wrapper’s setup hook feeds itself flags for each dependency that contains relevant libraries and headers.
+For example, the C compiler wrapper's setup hook feeds itself flags for each dependency that contains relevant libraries and headers.
 This is done by defining a bash function, and appending its name to one of `envBuildBuildHooks`, `envBuildHostHooks`, `envBuildTargetHooks`, `envHostHostHooks`, `envHostTargetHooks`, or `envTargetTargetHooks`.
-These 6 bash variables correspond to the 6 sorts of dependencies by platform (there’s 12 total but we ignore the propagated/non-propagated axis).
+These 6 bash variables correspond to the 6 sorts of dependencies by platform (there's 12 total but we ignore the propagated/non-propagated axis).
 
 Packages adding a hook should not hard code a specific hook, but rather choose a variable *relative* to how they are included.
-Returning to the C compiler wrapper example, if the wrapper itself is an `n` dependency, then it only wants to accumulate flags from `n + 1` dependencies, as only those ones match the compiler’s target platform.
-The `hostOffset` variable is defined with the current dependency’s host offset `targetOffset` with its target offset, before its setup hook is sourced.
-Additionally, since most environment hooks don’t care about the target platform, that means the setup hook can append to the right bash array by doing something like
+Returning to the C compiler wrapper example, if the wrapper itself is an `n` dependency, then it only wants to accumulate flags from `n + 1` dependencies, as only those ones match the compiler's target platform.
+The `hostOffset` variable is defined with the current dependency's host offset `targetOffset` with its target offset, before its setup hook is sourced.
+Additionally, since most environment hooks don't care about the target platform, that means the setup hook can append to the right bash array by doing something like
 
 ```bash
 addEnvHooks "$hostOffset" myBashFunction
@@ -1580,9 +1580,9 @@ addEnvHooks "$hostOffset" myBashFunction
 
 The *existence* of setups hooks has long been documented and packages inside Nixpkgs are free to use this mechanism.
 Other packages, however, should not rely on these mechanisms not changing between Nixpkgs versions.
-Because of the existing issues with this system, there’s little benefit from mandating it be stable for any period of time.
+Because of the existing issues with this system, there's little benefit from mandating it be stable for any period of time.
 
-First, let’s cover some setup hooks that are part of Nixpkgs default `stdenv`.
+First, let's cover some setup hooks that are part of Nixpkgs default `stdenv`.
 This means that they are run for every package built using `stdenv.mkDerivation`, even with custom builders.
 Some of these are platform specific, so they may run on Linux but not Darwin or vice-versa.
 
@@ -1745,35 +1745,35 @@ By setting `HOME` to a writable directory, this setup hook prevents failures in
 
 The Bintools Wrapper wraps the binary utilities for a bunch of miscellaneous purposes.
 These are GNU Binutils when targeting Linux, and a mix of cctools and GNU binutils for Darwin.
-\[The “Bintools” name is supposed to be a compromise between “Binutils” and “cctools” not denoting any specific implementation.\]
-Specifically, the underlying bintools package, and a C standard library (glibc or Darwin’s libSystem, just for the dynamic loader) are all fed in, and dependency finding, hardening (see below), and purity checks for each are handled by the Bintools Wrapper.
+\[The "Bintools" name is supposed to be a compromise between "Binutils" and "cctools" not denoting any specific implementation.\]
+Specifically, the underlying bintools package, and a C standard library (glibc or Darwin's libSystem, just for the dynamic loader) are all fed in, and dependency finding, hardening (see below), and purity checks for each are handled by the Bintools Wrapper.
 Packages typically depend on CC Wrapper, which in turn (at run time) depends on the Bintools Wrapper.
 
 The Bintools Wrapper was only just recently split off from CC Wrapper, so the division of labor is still being worked out.
-For example, it shouldn’t care about the C standard library, but just take a derivation with the dynamic loader (which happens to be the glibc on linux).
+For example, it shouldn't care about the C standard library, but just take a derivation with the dynamic loader (which happens to be the glibc on linux).
 Dependency finding however is a task both wrappers will continue to need to share, and probably the most important to understand.
 It is currently accomplished by collecting directories of host-platform dependencies (i.e. `buildInputs` and `nativeBuildInputs`) in environment variables.
-The Bintools Wrapper’s setup hook causes any `lib` and `lib64` subdirectories to be added to `NIX_LDFLAGS`.
+The Bintools Wrapper's setup hook causes any `lib` and `lib64` subdirectories to be added to `NIX_LDFLAGS`.
 Since the CC Wrapper and the Bintools Wrapper use the same strategy, most of the Bintools Wrapper code is sparsely commented and refers to the CC Wrapper.
-But the CC Wrapper’s code, by contrast, has quite lengthy comments.
+But the CC Wrapper's code, by contrast, has quite lengthy comments.
 The Bintools Wrapper merely cites those, rather than repeating them, to avoid falling out of sync.
 
 A final task of the setup hook is defining a number of standard environment variables to tell build systems which executables fulfill which purpose.
-They are defined to just be the base name of the tools, under the assumption that the Bintools Wrapper’s binaries will be on the path.
-Firstly, this helps poorly-written packages, e.g. ones that look for just `gcc` when `CC` isn’t defined yet `clang` is to be used.
+They are defined to just be the base name of the tools, under the assumption that the Bintools Wrapper's binaries will be on the path.
+Firstly, this helps poorly-written packages, e.g. ones that look for just `gcc` when `CC` isn't defined yet `clang` is to be used.
 Secondly, this helps packages not get confused when cross-compiling, in which case multiple Bintools Wrappers may simultaneously be in use.[^footnote-stdenv-per-platform-wrapper]
 `BUILD_`- and `TARGET_`-prefixed versions of the normal environment variable are defined for additional Bintools Wrappers, properly disambiguating them.
 
 A problem with this final task is that the Bintools Wrapper is honest and defines `LD` as `ld`.
 Most packages, however, firstly use the C compiler for linking, secondly use `LD` anyways, defining it as the C compiler, and thirdly, only so define `LD` when it is undefined as a fallback.
-This triple-threat means Bintools Wrapper will break those packages, as LD is already defined as the actual linker which the package won’t override yet doesn’t want to use.
+This triple-threat means Bintools Wrapper will break those packages, as LD is already defined as the actual linker which the package won't override yet doesn't want to use.
 The workaround is to define, just for the problematic package, `LD` as the C compiler.
 A good way to do this would be `preConfigure = "LD=$CC"`.
 
 ### CC Wrapper and hook {#cc-wrapper}
 
 The CC Wrapper wraps a C toolchain for a bunch of miscellaneous purposes.
-Specifically, a C compiler (GCC or Clang), wrapped binary tools, and a C standard library (glibc or Darwin’s libSystem, just for the dynamic loader) are all fed in, and dependency finding, hardening (see below), and purity checks for each are handled by the CC Wrapper.
+Specifically, a C compiler (GCC or Clang), wrapped binary tools, and a C standard library (glibc or Darwin's libSystem, just for the dynamic loader) are all fed in, and dependency finding, hardening (see below), and purity checks for each are handled by the CC Wrapper.
 Packages typically depend on the CC Wrapper, which in turn (at run-time) depends on the Bintools Wrapper.
 
 Dependency finding is undoubtedly the main task of the CC Wrapper.
@@ -1781,7 +1781,7 @@ This works just like the Bintools Wrapper, except that any `include` subdirector
 The setup hook itself contains elaborate comments describing the exact mechanism by which this is accomplished.
 
 Similarly, the CC Wrapper follows the Bintools Wrapper in defining standard environment variables with the names of the tools it wraps, for the same reasons described above.
-Importantly, while it includes a `cc` symlink to the c compiler for portability, the `CC` will be defined using the compiler’s “real name” (i.e. `gcc` or `clang`).
+Importantly, while it includes a `cc` symlink to the c compiler for portability, the `CC` will be defined using the compiler's "real name" (i.e. `gcc` or `clang`).
 This helps lousy build systems that inspect on the name of the compiler rather than run it.
 
 Here are some more packages that provide a setup hook.
@@ -1805,10 +1805,10 @@ As an example, these hooks can be used to extract `extraBefore`, `params` and `e
 
 *Measures taken to prevent dependencies on packages outside the store, and what you can do to prevent them.*
 
-GCC doesn’t search in locations such as `/usr/include`.
+GCC doesn't search in locations such as `/usr/include`.
 In fact, attempts to add such directories through the `-I` flag are filtered out.
-Likewise, the linker (from GNU binutils) doesn’t search in standard locations such as `/usr/lib`.
-Programs built on Linux are linked against a GNU C Library that likewise doesn’t search in the default system locations.
+Likewise, the linker (from GNU binutils) doesn't search in standard locations such as `/usr/lib`.
+Programs built on Linux are linked against a GNU C Library that likewise doesn't search in the default system locations.
 
 ## Hardening in Nixpkgs {#sec-hardening-in-nixpkgs}
 
@@ -1900,7 +1900,7 @@ This flag can sometimes conflict with a build-system's own attempts at enabling
 Adds the `-fPIC` compiler options.
 This options adds support for position independent code in shared libraries and thus making ASLR possible.
 
-Most notably, the Linux kernel, kernel modules and other code not running in an operating system environment like boot loaders won’t build with PIC enabled.
+Most notably, the Linux kernel, kernel modules and other code not running in an operating system environment like boot loaders won't build with PIC enabled.
 The compiler will is most cases complain that PIC is not supported for a specific build.
 
 This needs to be turned off or fixed for assembler errors similar to:
@@ -1934,7 +1934,7 @@ In almost all cases the `bindnow` flag must also be disabled and incompatible pr
 Adds the `-z now` linker option.
 During program load, all dynamic symbols are resolved, allowing for the complete GOT to be marked read-only (due to `relro`).
 This prevents GOT overwrite attacks.
-For very large applications, this can incur some performance loss during initial load while symbols are resolved, but this shouldn’t be an issue for daemons.
+For very large applications, this can incur some performance loss during initial load while symbols are resolved, but this shouldn't be an issue for daemons.
 
 This flag can break dynamic shared object loading.
 For instance, the module systems of Xorg and PHP are incompatible with this flag.
@@ -2032,7 +2032,7 @@ These checks may have an impact on performance in some cases.
 
 Adds the `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE` compiler flag.
 This flag only has an effect on libc++ targets, and when defined, enables a set of assertions that prevent undefined behavior caused by violating preconditions of the standard library.
-libc++ provides several hardening modes, and this "extensive" mode adds checks for undefined behavior that incur relatively little overhead but aren’t security-critical.
+libc++ provides several hardening modes, and this "extensive" mode adds checks for undefined behavior that incur relatively little overhead but aren't security-critical.
 The additional rigour impacts performance more than fast mode: benchmarking is recommended to determine if it is acceptable for a particular application.
 
 Enabling this flag implies enablement of checks from `libcxxhardeningfast`.
@@ -2052,7 +2052,7 @@ If enabling this flag, it is recommended to ensure the resultant packages are te
 
 [^footnote-stdenv-ignored-build-platform]: The build platform is ignored because it is a mere implementation detail of the package satisfying the dependency: As a general programming principle, dependencies are always *specified* as interfaces, not concrete implementation.
 [^footnote-stdenv-native-dependencies-in-path]: Currently, this means for native builds all dependencies are put on the `PATH`. But in the future that may not be the case for sake of matching cross: the platforms would be assumed to be unique for native and cross builds alike, so only the `depsBuild*` and `nativeBuildInputs` would be added to the `PATH`.
-[^footnote-stdenv-propagated-dependencies]: Nix itself already takes a package’s transitive dependencies into account, but this propagation ensures nixpkgs-specific infrastructure like [setup hooks](#ssec-setup-hooks) also are run as if it were a propagated dependency.
+[^footnote-stdenv-propagated-dependencies]: Nix itself already takes a package's transitive dependencies into account, but this propagation ensures nixpkgs-specific infrastructure like [setup hooks](#ssec-setup-hooks) also are run as if it were a propagated dependency.
 [^footnote-stdenv-find-inputs-location]: The `findInputs` function, currently residing in `pkgs/stdenv/generic/setup.sh`, implements the propagation logic.
 [^footnote-stdenv-sys-lib-search-path]: It clears the `sys_lib_*search_path` variables in the Libtool script to prevent Libtool from using libraries in `/usr/lib` and such.
 [^footnote-stdenv-build-time-guessing-impurity]: Eventually these will be passed building natively as well, to improve determinism: build-time guessing, as is done today, is a risk of impurity.
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index b6407da0b1ae..b0d435815985 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -98,7 +98,7 @@ That is left to the package maintainer.
 All users of Nixpkgs are free software users, and many users (and developers) of Nixpkgs want to limit and tightly control their exposure to unfree software.
 At the same time, many users need (or want) to run some specific pieces of proprietary software.
 Nixpkgs includes some expressions for unfree software packages.
-By default unfree software cannot be installed and doesn’t show up in searches.
+By default unfree software cannot be installed and doesn't show up in searches.
 
 There are several ways to tweak how Nix handles a package which has been marked as unfree.
 
diff --git a/nixos/README.md b/nixos/README.md
index aa5b2ed9ab74..e342d8aacebb 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -5,7 +5,7 @@ More information can be found at https://nixos.org/nixos and in the manual in do
 
 ## Testing changes
 
-You can add new module to your NixOS configuration file (usually it’s `/etc/nixos/configuration.nix`).
+You can add new module to your NixOS configuration file (usually it's `/etc/nixos/configuration.nix`).
 And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> --fast`.
 
 ## Commit conventions
@@ -32,7 +32,7 @@ And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> -
 ## Reviewing contributions
 
 When changing the bootloader installation process, extra care must be taken.
-Grub installations cannot be rolled back, hence changes may break people’s installations forever.
+Grub installations cannot be rolled back, hence changes may break people's installations forever.
 For any non-trivial change to the bootloader please file a PR asking for review, especially from \@edolstra.
 
 ### Module updates
diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
index 48f7341bf39a..c809782772ec 100644
--- a/nixos/doc/manual/administration/boot-problems.section.md
+++ b/nixos/doc/manual/administration/boot-problems.section.md
@@ -1,7 +1,7 @@
 # Boot Problems {#sec-boot-problems}
 
 If NixOS fails to boot, there are a number of kernel command line parameters that may help you to identify or fix the issue.
-You can add these parameters in the GRUB boot menu by pressing “e” to modify the selected boot entry and editing the line starting with `linux`.
+You can add these parameters in the GRUB boot menu by pressing "e" to modify the selected boot entry and editing the line starting with `linux`.
 
 {manpage}`kernel-command-line(7)` documents the kernel parameters accepted by systemd.
 Those include many that are helpful for debugging boot issues, such as `systemd.debug_shell` and `rescue`.
@@ -13,5 +13,5 @@ Some also have `rd.`‐prefixed variants that apply to stage 1.
 This can be used for SSH access if there are issues using the terminal.
 
 If no login prompts or X11 login screens appear (e.g. due to hanging dependencies), you can press Alt+ArrowUp.
-If you’re lucky, this will start `rescue.target` (described in {manpage}`systemd.special(7)`).
+If you're lucky, this will start `rescue.target` (described in {manpage}`systemd.special(7)`).
 (Also note that since most units have a 90-second timeout before systemd gives up on them, the `agetty` login prompts should appear eventually unless something is very wrong.)
diff --git a/nixos/doc/manual/administration/systemd-state.section.md b/nixos/doc/manual/administration/systemd-state.section.md
index b0759b90ae1c..b29ecd75e474 100644
--- a/nixos/doc/manual/administration/systemd-state.section.md
+++ b/nixos/doc/manual/administration/systemd-state.section.md
@@ -19,7 +19,7 @@ Such a `machine-id(5)` can be set by writing it to `/etc/machine-id` or through
 
 Moreover, `systemd` expects its state directory — `/var/lib/systemd` — to persist, for:
 
-- {manpage}`systemd-random-seed(8)`, which loads a 256b “seed” into the kernel's RNG at boot time, and saves a fresh one during shutdown;
+- {manpage}`systemd-random-seed(8)`, which loads a 256b "seed" into the kernel's RNG at boot time, and saves a fresh one during shutdown;
 - {manpage}`systemd.timer(5)` with `Persistent=yes`, which are then run after boot if the timer would have triggered during the time the system was shut down;
 - {manpage}`systemd-coredump(8)` to store core dumps there by default; (see {manpage}`coredump.conf(5)`)
 - {manpage}`systemd-timesyncd(8)`;
diff --git a/nixos/doc/manual/configuration/abstractions.section.md b/nixos/doc/manual/configuration/abstractions.section.md
index b9ad882661c7..2e40550768ac 100644
--- a/nixos/doc/manual/configuration/abstractions.section.md
+++ b/nixos/doc/manual/configuration/abstractions.section.md
@@ -1,6 +1,6 @@
 # Abstractions {#sec-module-abstractions}
 
-If you find yourself repeating yourself over and over, it’s time to abstract.
+If you find yourself repeating yourself over and over, it's time to abstract.
 Take, for instance, this Apache HTTP Server configuration:
 
 ```nix
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index dc32569dff1c..0970b452d701 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -422,7 +422,7 @@ Use the following commands:
     This allows you to easily roll back to a previous configuration if something goes wrong.
 
     Use your declared user account to log in.
-    If you didn’t declare one, you should still be able to log in using the `root` user.
+    If you didn't declare one, you should still be able to log in using the `root` user.
 
     ::: {.note}
     Some graphical display managers such as SDDM do not allow `root` login by default, so you might need to switch to TTY.
diff --git a/nixos/doc/manual/preface.md b/nixos/doc/manual/preface.md
index 80906b663e6e..d0120f9d72c2 100644
--- a/nixos/doc/manual/preface.md
+++ b/nixos/doc/manual/preface.md
@@ -4,7 +4,7 @@ This manual describes how to install, use and extend NixOS, a Linux distribution
 
 Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the [Nix manual](https://nixos.org/nix/manual) and the [Nixpkgs manual](https://nixos.org/nixpkgs/manual).
 
-If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
+If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [the NixOS GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
 
 ::: {.note}
 Commands prefixed with `#` have to be run as root.
diff --git a/nixos/modules/services/desktop-managers/gnome.md b/nixos/modules/services/desktop-managers/gnome.md
index 82a5b167c5a7..1db99c635fa6 100644
--- a/nixos/modules/services/desktop-managers/gnome.md
+++ b/nixos/modules/services/desktop-managers/gnome.md
@@ -24,7 +24,7 @@ The default applications used in NixOS are very minimal, inspired by the default
 
 ### GNOME without the apps {#sec-gnome-without-the-apps}
 
-If you’d like to only use the GNOME desktop and not the apps, you can disable them with:
+If you'd like to only use the GNOME desktop and not the apps, you can disable them with:
 
 ```nix
 { services.gnome.core-apps.enable = false; }
@@ -32,7 +32,7 @@ If you’d like to only use the GNOME desktop and not the apps, you can disable
 
 and none of them will be installed.
 
-If you’d only like to omit a subset of the core utilities, you can use
+If you'd only like to omit a subset of the core utilities, you can use
 [](#opt-environment.gnome.excludePackages).
 Note that this mechanism can only exclude core utilities, games and core developer tools.
 
@@ -95,10 +95,10 @@ The following example uses `xmonad` window manager:
 
 ## Icons and GTK Themes {#sec-gnome-icons-and-gtk-themes}
 
-Icon themes and GTK themes don’t require any special option to install in NixOS.
+Icon themes and GTK themes don't require any special option to install in NixOS.
 
 You can add them to [](#opt-environment.systemPackages) and switch to them with GNOME Tweaks.
-If you’d like to do this manually in dconf, change the values of the following keys:
+If you'd like to do this manually in dconf, change the values of the following keys:
 
 ```
 /org/gnome/desktop/interface/gtk-theme
@@ -110,7 +110,7 @@ in `dconf-editor`
 ## Shell Extensions {#sec-gnome-shell-extensions}
 
 Most Shell extensions are packaged under the `gnomeExtensions` attribute.
-Some packages that include Shell extensions, like `gpaste`, don’t have their extension decoupled under this attribute.
+Some packages that include Shell extensions, like `gpaste`, don't have their extension decoupled under this attribute.
 
 You can install them like any other package:
 
@@ -130,7 +130,7 @@ It is possible to use a [GSettings override](#sec-gnome-gsettings-overrides) for
 
 ## GSettings Overrides {#sec-gnome-gsettings-overrides}
 
-Majority of software building on the GNOME platform use GLib’s [GSettings](https://developer.gnome.org/gio/unstable/GSettings.html) system to manage runtime configuration.
+Majority of software building on the GNOME platform use GLib's [GSettings](https://developer.gnome.org/gio/unstable/GSettings.html) system to manage runtime configuration.
 For our purposes, the system consists of XML schemas describing the individual configuration options, stored in the package, and a settings backend, where the values of the settings are stored.
 On NixOS, like on most Linux distributions, dconf database is used as the backend.
 
@@ -139,7 +139,7 @@ Using overrides will allow you to pre-seed user settings before you even start t
 
 ::: {.warning}
 Overrides really only change the default values for GSettings keys so if you or an application changes the setting value, the value set by the override will be ignored.
-Until [NixOS’s dconf module implements changing values](https://github.com/NixOS/nixpkgs/issues/54150), you will either need to keep that in mind and clear the setting from the backend using `dconf reset` command when that happens, or use the [module from home-manager](https://nix-community.github.io/home-manager/options.html#opt-dconf.settings).
+Until [NixOS's dconf module implements changing values](https://github.com/NixOS/nixpkgs/issues/54150), you will either need to keep that in mind and clear the setting from the backend using `dconf reset` command when that happens, or use the [module from home-manager](https://nix-community.github.io/home-manager/options.html#opt-dconf.settings).
 :::
 
 You can override the default GSettings values using the
@@ -179,6 +179,6 @@ You can use `dconf-editor` tool to explore which GSettings you can set.
 
 Yes you can, and any other display-manager in NixOS.
 
-However, it doesn’t work correctly for the Wayland session of GNOME Shell yet, and won’t be able to lock your screen.
+However, it doesn't work correctly for the Wayland session of GNOME Shell yet, and won't be able to lock your screen.
 
 See [this issue.](https://github.com/NixOS/nixpkgs/issues/56342)
diff --git a/nixos/modules/services/desktop-managers/pantheon.md b/nixos/modules/services/desktop-managers/pantheon.md
index 046805185c0a..7c0adedfe5b7 100644
--- a/nixos/modules/services/desktop-managers/pantheon.md
+++ b/nixos/modules/services/desktop-managers/pantheon.md
@@ -66,7 +66,7 @@ this could be most useful for testing a particular plug-in in isolation.
 
 ## FAQ {#sec-pantheon-faq}
 
-[I have switched from a different desktop and Pantheon’s theming looks messed up.]{#sec-pantheon-faq-messed-up-theme}
+[I have switched from a different desktop and Pantheon's theming looks messed up.]{#sec-pantheon-faq-messed-up-theme}
   : Open Switchboard and go to: Administration → About → Restore Default Settings → Restore Settings.
     This will reset any dconf settings to their Pantheon defaults.
     Note this could reset certain GNOME specific preferences if that desktop was used prior.
diff --git a/nixos/modules/services/networking/firefox-syncserver.md b/nixos/modules/services/networking/firefox-syncserver.md
index a5c8ab28a2f5..7ea7626a2bbc 100644
--- a/nixos/modules/services/networking/firefox-syncserver.md
+++ b/nixos/modules/services/networking/firefox-syncserver.md
@@ -79,7 +79,7 @@ To configure an Android version of Firefox to use your server:
 
 - First ensure that you are disconnected from you Mozilla account.
 - Go to App Menu > Settings > About Firefox and click the logo 5 times.
-  You should see a “debug menu enabled” notification.
+  You should see a "debug menu enabled" notification.
 - Back to the main menu, a new menu "sync debug" should have appeared.
 - In this menu, set "custom sync server" to `https://myhostname:5000/1.0/sync/1.5`.
 
diff --git a/nixos/modules/services/networking/meshtastic.md b/nixos/modules/services/networking/meshtastic.md
index 41ed8c668f8f..ecc89ed400f7 100644
--- a/nixos/modules/services/networking/meshtastic.md
+++ b/nixos/modules/services/networking/meshtastic.md
@@ -46,4 +46,4 @@ All available configuration directives are documented in the
 [standard Meshtastic configuration file](https://github.com/meshtastic/firmware/blob/develop/bin/config-dist.yaml).
 
 The service uses a dedicated user and group account (`meshtasticd`) by default.
-If you override the service user, ensure it is a member of the `spi` and `gpio` groups so it can access the required hardware devices, as mandated by Meshtastic’s default `udev` rules.
+If you override the service user, ensure it is a member of the `spi` and `gpio` groups so it can access the required hardware devices, as mandated by Meshtastic's default `udev` rules.
diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index 89c15a79e73c..ee554e5fbaa9 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -149,7 +149,7 @@ Akkoma can generate previews for media.
 Akkoma will be deployed with the `akkoma-fe` and `admin-fe` frontends by default.
 These can be modified by setting [{option}`services.akkoma.frontends`](options.html#opt-services.akkoma.frontends).
 
-The following example overrides the primary frontend’s default configuration using a custom derivation.
+The following example overrides the primary frontend's default configuration using a custom derivation.
 
 ```nix
 {
diff --git a/pkgs/README.md b/pkgs/README.md
index 9203fe3b41bf..42a221d3e79b 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -112,7 +112,7 @@ To add a package to Nixpkgs:
 
    If the package is written in a language other than C, you should use [the corresponding language framework](https://nixos.org/manual/nixpkgs/stable/#chap-language-support).
 
-   You can have a look at the existing Nix expressions under `pkgs/` to see how it’s done, some of which are also using the [category hierarchy](#category-hierarchy).
+   You can have a look at the existing Nix expressions under `pkgs/` to see how it's done, some of which are also using the [category hierarchy](#category-hierarchy).
    Here are some good ones:
 
    - GNU Hello: [`pkgs/by-name/he/hello/package.nix`](./by-name/he/hello/package.nix).
@@ -136,7 +136,7 @@ To add a package to Nixpkgs:
      A reusable build function for Firefox, Thunderbird and Librewolf.
 
    - JDiskReport, a Java utility: [`pkgs/by-name/jd/jdiskreport/package.nix`](./by-name/jd/jdiskreport/package.nix).
-     Nixpkgs doesn’t have a decent `stdenv` for Java yet so this is pretty ad-hoc.
+     Nixpkgs doesn't have a decent `stdenv` for Java yet so this is pretty ad-hoc.
 
    - XML::Simple, a Perl module: [`pkgs/top-level/perl-packages.nix`](top-level/perl-packages.nix) (search for the `XMLSimple` attribute).
      Most Perl modules are so simple to build that they are defined directly in `perl-packages.nix`; no need to make a separate file for them.
@@ -151,7 +151,7 @@ To add a package to Nixpkgs:
 
      - If this is your first time contributing (welcome!), [add yourself to the maintainers list](../maintainers/README.md#how-to-become-a-maintainer) in a separate commit.
 
-   - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
+   - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it's still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
 
    - The exact syntax and semantics of the Nix expression language, including the built-in functions, can be found in the [Nix language reference](https://nixos.org/manual/nix/stable/language/).
 
@@ -233,36 +233,36 @@ The category hierarchy may still be used for packages that should be imported us
 
 If that is the case for a new package, here are some rules for picking the right category.
 Many packages fall under several categories; what matters is the _primary_ purpose of a package.
-For example, the `libxml2` package builds both a library and some tools; but it’s a library foremost, so it goes under `pkgs/development/libraries`.
+For example, the `libxml2` package builds both a library and some tools; but it's a library foremost, so it goes under `pkgs/development/libraries`.
 
 <details>
 <summary>Categories</summary>
 
-**If it’s used to support _software development_:**
+**If it's used to support _software development_:**
 
-- **If it’s a _library_ used by other packages:**
+- **If it's a _library_ used by other packages:**
 
   - `development/libraries` (e.g. `libxml2`)
 
-- **If it’s a _compiler_:**
+- **If it's a _compiler_:**
 
   - `development/compilers` (e.g. `gcc`)
 
-- **If it’s an _interpreter_:**
+- **If it's an _interpreter_:**
 
   - `development/interpreters` (e.g. `guile`)
 
-- **If it’s a (set of) development _tool(s)_:**
+- **If it's a (set of) development _tool(s)_:**
 
-  - **If it’s a _parser generator_ (including lexers):**
+  - **If it's a _parser generator_ (including lexers):**
 
     - `development/tools/parsing` (e.g. `bison`, `flex`)
 
-  - **If it’s a _build manager_:**
+  - **If it's a _build manager_:**
 
     - `development/tools/build-managers` (e.g. `gnumake`)
 
-  - **If it’s a _language server_:**
+  - **If it's a _language server_:**
 
     - `development/tools/language-servers` (e.g. `ccls` or `nil`)
 
@@ -274,31 +274,31 @@ For example, the `libxml2` package builds both a library and some tools; but it
 
   - `development/misc`
 
-**If it’s a (set of) _tool(s)_:**
+**If it's a (set of) _tool(s)_:**
 
 (A tool is a relatively small program, especially one intended to be used non-interactively.)
 
-- **If it’s for _networking_:**
+- **If it's for _networking_:**
 
   - `tools/networking` (e.g. `wget`)
 
-- **If it’s for _text processing_:**
+- **If it's for _text processing_:**
 
   - `tools/text` (e.g. `diffutils`)
 
-- **If it’s a _system utility_, i.e., something related or essential to the operation of a system:**
+- **If it's a _system utility_, i.e., something related or essential to the operation of a system:**
 
   - `tools/system` (e.g. `cron`)
 
-- **If it’s an _archiver_ (which may include a compression function):**
+- **If it's an _archiver_ (which may include a compression function):**
 
   - `tools/archivers` (e.g. `zip`, `tar`)
 
-- **If it’s a _compression_ program:**
+- **If it's a _compression_ program:**
 
   - `tools/compression` (e.g. `gzip`, `bzip2`)
 
-- **If it’s a _security_-related program:**
+- **If it's a _security_-related program:**
 
   - `tools/security` (e.g. `nmap`, `gnupg`)
 
@@ -306,13 +306,13 @@ For example, the `libxml2` package builds both a library and some tools; but it
 
   - `tools/misc`
 
-**If it’s a _shell_:**
+**If it's a _shell_:**
 
 - `shells` (e.g. `bash`)
 
-**If it’s a _server_:**
+**If it's a _server_:**
 
-- **If it’s a web server:**
+- **If it's a web server:**
 
   - `servers/http` (e.g. `apache-httpd`)
 
@@ -320,49 +320,49 @@ For example, the `libxml2` package builds both a library and some tools; but it
 
   - `servers/misc`
 
-**If it’s a _desktop environment_:**
+**If it's a _desktop environment_:**
 
 - `desktops` (e.g. `kde`, `gnome`, `enlightenment`)
 
-**If it’s a _window manager_:**
+**If it's a _window manager_:**
 
 - `applications/window-managers` (e.g. `awesome`, `stumpwm`)
 
-**If it’s an _application_:**
+**If it's an _application_:**
 
 A (typically large) program with a distinct user interface, primarily used interactively.
 
-- **If it’s a _version management system_:**
+- **If it's a _version management system_:**
 
   - `applications/version-management` (e.g. `subversion`)
 
-- **If it’s a _terminal emulator_:**
+- **If it's a _terminal emulator_:**
 
   - `applications/terminal-emulators` (e.g. `alacritty` or `rxvt`)
 
-- **If it’s a _file manager_:**
+- **If it's a _file manager_:**
 
   - `applications/file-managers` (e.g. `mc` or `ranger` or `pcmanfm`)
 
-- **If it’s for _video playback / editing_:**
+- **If it's for _video playback / editing_:**
 
   - `applications/video` (e.g. `vlc`)
 
-- **If it’s for _graphics viewing / editing_:**
+- **If it's for _graphics viewing / editing_:**
 
   - `applications/graphics` (e.g. `gimp`)
 
-- **If it’s for _networking_:**
+- **If it's for _networking_:**
 
-  - **If it’s a _mailreader_:**
+  - **If it's a _mailreader_:**
 
     - `applications/networking/mailreaders` (e.g. `thunderbird`)
 
-  - **If it’s a _newsreader_:**
+  - **If it's a _newsreader_:**
 
     - `applications/networking/newsreaders` (e.g. `pan`)
 
-  - **If it’s a _web browser_:**
+  - **If it's a _web browser_:**
 
     - `applications/networking/browsers` (e.g. `firefox`)
 
@@ -374,33 +374,33 @@ A (typically large) program with a distinct user interface, primarily used inter
 
   - `applications/misc`
 
-**If it’s _data_ (i.e., does not have a straight-forward executable semantics):**
+**If it's _data_ (i.e., does not have a straight-forward executable semantics):**
 
-- **If it’s a _font_:**
+- **If it's a _font_:**
 
   - `data/fonts`
 
-- **If it’s an _icon theme_:**
+- **If it's an _icon theme_:**
 
   - `data/icons`
 
-- **If it’s related to _SGML/XML processing_:**
+- **If it's related to _SGML/XML processing_:**
 
-  - **If it’s an _XML DTD_:**
+  - **If it's an _XML DTD_:**
 
     - `data/sgml+xml/schemas/xml-dtd` (e.g. `docbook`)
 
-  - **If it’s an _XSLT stylesheet_:**
+  - **If it's an _XSLT stylesheet_:**
 
     (Okay, these are executable...)
 
     - `data/sgml+xml/stylesheets/xslt` (e.g. `docbook-xsl`)
 
-- **If it’s a _theme_ for a _desktop environment_, a _window manager_ or a _display manager_:**
+- **If it's a _theme_ for a _desktop environment_, a _window manager_ or a _display manager_:**
 
   - `data/themes`
 
-**If it’s a _game_:**
+**If it's a _game_:**
 
 - `games`
 
@@ -458,7 +458,7 @@ Follow these guidelines:
 
     Example: `json-c_0_9` and `json-c_0_11`
 
-    If there is an obvious “default” version, make an extra attribute.
+    If there is an obvious "default" version, make an extra attribute.
 
     Example: `json-c = json-c_0_9;`
 
@@ -484,7 +484,7 @@ These are the guidelines for the `version` attribute of a package:
   Example: Given a project that has no tags or released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.
 
 Because every version of a package in Nixpkgs creates a potential maintenance burden, old versions of a package should not be kept unless there is a good reason to do so.
-For instance, Nixpkgs contains several versions of GCC because other packages don’t build with the latest version of GCC.
+For instance, Nixpkgs contains several versions of GCC because other packages don't build with the latest version of GCC.
 Other examples are having both the latest stable and latest pre-release version of a package, or to keep several major releases of an application that differ significantly in functionality.
 
 If there is only one version of a package, its Nix expression should be named (e.g) `pkgs/by-name/xy/xyz/package.nix`.
diff --git a/pkgs/by-name/te/textlint-rule-en-max-word-count/test.md b/pkgs/by-name/te/textlint-rule-en-max-word-count/test.md
index 717096b6f333..3d60996ed3af 100644
--- a/pkgs/by-name/te/textlint-rule-en-max-word-count/test.md
+++ b/pkgs/by-name/te/textlint-rule-en-max-word-count/test.md
@@ -1 +1 @@
-Nix is a tool that takes a unique approach to package management and system configuration, learn how to make reproducible declarative and reliable systems, Nix builds packages in isolation from each other, this ensures that they are reproducible and don’t have undeclared dependencies, so if a package works on one machine, it will also work on another.
+Nix is a tool that takes a unique approach to package management and system configuration, learn how to make reproducible declarative and reliable systems, Nix builds packages in isolation from each other, this ensures that they are reproducible and don't have undeclared dependencies, so if a package works on one machine, it will also work on another.
diff --git a/pkgs/development/compilers/swift/README.md b/pkgs/development/compilers/swift/README.md
index c21cf31acebb..d9f6dd99057b 100644
--- a/pkgs/development/compilers/swift/README.md
+++ b/pkgs/development/compilers/swift/README.md
@@ -13,6 +13,6 @@ We want to follow the latest version when possible.
 
 After the update script is run, your next task is updating the patches.
 Use `git am` to apply the patches to the tag to the new version and fix any conflicts that happen.
-If a package is used by the bootstrap compiler, and you need to update patches, use `patchesForVersion` if it’s not being used already to use different patches for each version.
+If a package is used by the bootstrap compiler, and you need to update patches, use `patchesForVersion` if it's not being used already to use different patches for each version.
 
-Note: You’ll have to determine the versions of swift-docc-render and swift-tools-protocols manually.
+Note: You'll have to determine the versions of swift-docc-render and swift-tools-protocols manually.
diff --git a/pkgs/misc/documentation-highlighter/README.md b/pkgs/misc/documentation-highlighter/README.md
index 15fe8ac9ea27..8e6b1ac37186 100644
--- a/pkgs/misc/documentation-highlighter/README.md
+++ b/pkgs/misc/documentation-highlighter/README.md
@@ -20,7 +20,7 @@ https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/
 
 Highlight.js is a syntax highlighter written in JavaScript. It works in
 the browser as well as on the server. It works with pretty much any
-markup, doesn’t depend on any framework, and has automatic language
+markup, doesn't depend on any framework, and has automatic language
 detection.
 
 If you'd like to read the full README:<br>
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 6dde4ba8ed23..9bd1bcea8960 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -72,7 +72,7 @@ Make sure to update this in `texlive.bin.context`, when updating TeX Live.
 The license of each package in texlive is automatically extracted from texlive's texlive.tlpdb into tlpdb.nix.
 The combined licenses of the schemes is stored separately in `default.nix` and must be kept in sync with the licenses of the actual contents of these schemes.
 Whether this is the case can be verified with the `pkgs.tests.texlive.licenses` test.
-In case of a mismatch, copy the “correct” license lists reported by the test into `default.nix`.
+In case of a mismatch, copy the "correct" license lists reported by the test into `default.nix`.
 
 ### Running the testsuite
 
