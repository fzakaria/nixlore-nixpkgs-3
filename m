From: "amckague" <amckague@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error building xmonad-extras after 4e7fdb3fa6c
Date: Wed, 19 Dec 2018 07:07:42 +0000
Message-ID: <52516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52516
X-GitHub-Login: amckague
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
xmonad-extras fails to build after 4e7fdb3fa6c
```
Building library for xmonad-extras-0.15..
[1 of 7] Compiling XMonad.Actions.Eval ( XMonad/Actions/Eval.hs, dist/build/XMonad/Actions/Eval.o )
configuring
configureFlags: --verbose --prefix=/nix/store/mzccsw4vmvibrdah2p86w08am7pi3kxv-xmobar-0.29.3 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/xgz5mq2scnhpf1j2m6jx3cxhgvkw2bvd-xmobar-0.29.3-doc/share/doc/xmobar-0.29.3 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections -fwith_alsa -fwith_conduit -fwith_datezone -fwith_dbus -fwith_inotify -fwith_iwlib -fwith_mpd -fwith_mpris -fwith_rtsopts -fwith_threaded -fwith_utf8 -fwith_uvmeter -fwith_weather -fwith_xft -fwith_xpm --extra-lib-dirs=/nix/store/4krvsgy6fx1q5ppl9f7w7pm27dfy2p76-ncurses-6.1-20181027/lib --extra-lib-dirs=/nix/store/wzg1jgp93m33mb2fd6nw0z1g3f8qjd82-gmp-6.1.2/lib --extra-include-dirs=/nix/store/0x149ww8j3by8jg4rv4i61n4k9a72xq4-libXpm-3.5.12-dev/include --extra-lib-dirs=/nix/store/0x149ww8j3by8jg4rv4i61n4k9a72xq4-libXpm-3.5.12-dev/lib --extra-include-dirs=/nix/store/xyrpaga82qh6gk21wq6rnflr0dxrkxpf-libX11-1.6.7-dev/include --extra-lib-dirs=/nix/store/xyrpaga82qh6gk21wq6rnflr0dxrkxpf-libX11-1.6.7-dev/lib --extra-include-dirs=/nix/store/s4qwg05v33a2wv38rvvdxh9m625spdr0-libxcb-1.13.1-dev/include --extra-lib-dirs=/nix/store/s4qwg05v33a2wv38rvvdxh9m625spdr0-libxcb-1.13.1-dev/lib --extra-lib-dirs=/nix/store/6dga3n1bv55r95960imsddzzpdh45kvw-libxcb-1.13.1/lib --extra-include-dirs=/nix/store/hjfk91rwsmyslgfyq3ia40pkkhv3l5nq-xproto-7.0.31/include --extra-lib-dirs=/nix/store/hjfk91rwsmyslgfyq3ia40pkkhv3l5nq-xproto-7.0.31/lib --extra-include-dirs=/nix/store/4jbdr79ykwh6s0bwf5xydsgycs4af5aa-kbproto-1.0.7/include --extra-lib-dirs=/nix/store/4jbdr79ykwh6s0bwf5xydsgycs4af5aa-kbproto-1.0.7/lib --extra-lib-dirs=/nix/store/i8fl9r7jf937cb0vbg6ic6niqmc7phdm-libX11-1.6.7/lib --extra-lib-dirs=/nix/store/311lfszcxi2bf491zg09z2ik3znnz5xi-libXpm-3.5.12/lib --extra-include-dirs=/nix/store/9vf0m5v2ci6ii8drl87lzmh66qbpkqyc-libXrandr-1.5.1-dev/include --extra-lib-dirs=/nix/store/9vf0m5v2ci6ii8drl87lzmh66qbpkqyc-libXrandr-1.5.1-dev/lib --extra-include-dirs=/nix/store/ccia74a8jbr8imq8qa3fkw579mnpl5gw-libXrender-0.9.10-dev/include --extra-lib-dirs=/nix/store/ccia74a8jbr8imq8qa3fkw579mnpl5gw-libXrender-0.9.10-dev/lib --extra-include-dirs=/nix/store/hb5cyxn4sfwmpljsw12j4bfnn87y2xi5-renderproto-0.11.1/include --extra-lib-dirs=/nix/store/hb5cyxn4sfwmpljsw12j4bfnn87y2xi5-renderproto-0.11.1/lib --extra-include-dirs=/nix/store/hb5cyxn4sfwmpljsw12j4bfnn87y2xi5-renderproto-0.11.1/include --extra-lib-dirs=/nix/store/hb5cyxn4sfwmpljsw12j4bfnn87y2xi5-renderproto-0.11.1/lib --extra-lib-dirs=/nix/store/r9j0ba8pf2phgl2p4ihc5yljn2k9afgf-libXrender-0.9.10/lib --extra-include-dirs=/nix/store/lfpn61fpj1v5gfm4djichachd3c1bxzv-randrproto-1.5.0/include --extra-lib-dirs=/nix/store/lfpn61fpj1v5gfm4djichachd3c1bxzv-randrproto-1.5.0/lib --extra-lib-dirs=/nix/store/jbv672myv0zvhm9milqxgr96dcvdkzjv-libXrandr-1.5.1/lib --extra-include-dirs=/nix/store/2riphp5xdgx82xy5lzrk6ym1m6lhsxn3-wireless-tools-30.pre2/include --extra-lib-dirs=/nix/store/2riphp5xdgx82xy5lzrk6ym1m6lhsxn3-wireless-tools-30.pre2/lib
[2 of 7] Compiling XMonad.Actions.Volume ( XMonad/Actions/Volume.hs, dist/build/XMonad/Actions/Volume.o )

XMonad/Actions/Volume.hs:188:38: error:
    • Couldn't match type ‘CLong’ with ‘Integer’
      Expected type: (Integer, Integer)
        Actual type: (CLong, CLong)
    • In the first argument of ‘fromRange’, namely ‘range’
      In the first argument of ‘(.)’, namely ‘fromRange range’
      In the first argument of ‘map’, namely
        ‘(fromRange range . fromJust)’
    |
188 |   return $ geomMean $ map (fromRange range . fromJust) vals
    |                                      ^^^^^

XMonad/Actions/Volume.hs:188:56: error:
    • Couldn't match type ‘CLong’ with ‘Integer’
      Expected type: [Maybe Integer]
        Actual type: [Maybe CLong]
    • In the second argument of ‘map’, namely ‘vals’
      In the second argument of ‘($)’, namely
        ‘map (fromRange range . fromJust) vals’
      In the second argument of ‘($)’, namely
        ‘geomMean $ map (fromRange range . fromJust) vals’
    |
188 |   return $ geomMean $ map (fromRange range . fromJust) vals
    |                                                        ^^^^

XMonad/Actions/Volume.hs:204:31: error:
    • Couldn't match expected type ‘CLong’ with actual type ‘Integer’
    • In the third argument of ‘setChannel’, namely
        ‘(toRange range (clip v))’
      In a stmt of a 'do' block:
        setChannel chan volChans (toRange range (clip v))
      In the expression:
        do setChannel chan volChans (toRange range (clip v))
    |
204 |     setChannel chan volChans (toRange range (clip v))
    |                               ^^^^^^^^^^^^^^^^^^^^^^

XMonad/Actions/Volume.hs:204:39: error:
    • Couldn't match type ‘CLong’ with ‘Integer’
      Expected type: (Integer, Integer)
        Actual type: (CLong, CLong)
    • In the first argument of ‘toRange’, namely ‘range’
      In the third argument of ‘setChannel’, namely
        ‘(toRange range (clip v))’
      In a stmt of a 'do' block:
        setChannel chan volChans (toRange range (clip v))
    |
204 |     setChannel chan volChans (toRange range (clip v))
    |                                       ^^^^^
[3 of 7] Compiling XMonad.Hooks.PerWindowKbdLayout ( dist/build/XMonad/Hooks/PerWindowKbdLayout.hs, dist/build/XMonad/Hooks/PerWindowKbdLayout.o )

XMonad/Hooks/PerWindowKbdLayout.hsc:65:10: warning: [-Wmissing-methods]
    • No explicit implementation for
        either ‘poke’ or ‘pokeElemOff’ or ‘pokeByteOff’
    • In the instance declaration for ‘Storable XkbStateRec’
   |
65 | instance Storable XkbStateRec where
   |          ^^^^^^^^^^^^^^^^^^^^
[4 of 7] Compiling XMonad.Prompt.Eval ( XMonad/Prompt/Eval.hs, dist/build/XMonad/Prompt/Eval.o )
Using Parsec parser
Configuring xmobar-0.29.3...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
alsa-mixer >0.2.0.2 && <0.3

builder for '/nix/store/96cxh4lxmys1cjx74vnf1s46mj7ybl5q-xmobar-0.29.3.drv' failed with exit code 1
[5 of 7] Compiling XMonad.Prompt.MPD ( XMonad/Prompt/MPD.hs, dist/build/XMonad/Prompt/MPD.o )
[6 of 7] Compiling XMonad.Util.Brightness ( XMonad/Util/Brightness.hs, dist/build/XMonad/Util/Brightness.o )

XMonad/Util/Brightness.hs:106:3: warning: [-Wname-shadowing]
    This binding for ‘max’ shadows the existing binding
      imported from ‘Prelude’ at XMonad/Util/Brightness.hs:74:1-14
      (and originally defined in ‘ghc-prim-0.5.2.0:GHC.Classes’)
    |
106 |   max <- getFromFile maxfile readInt
    |   ^^^

XMonad/Util/Brightness.hs:114:9: warning: [-Wname-shadowing]
    This binding for ‘max’ shadows the existing binding
      imported from ‘Prelude’ at XMonad/Util/Brightness.hs:74:1-14
      (and originally defined in ‘ghc-prim-0.5.2.0:GHC.Classes’)
    |
114 | guard f max current
    |         ^^^
[7 of 7] Compiling XMonad.Util.WindowPropertiesRE ( XMonad/Util/WindowPropertiesRE.hs, dist/build/XMonad/Util/WindowPropertiesRE.o )

XMonad/Util/WindowPropertiesRE.hs:27:1: warning: [-Wdeprecations]
    Module ‘XMonad.Layout.LayoutBuilderP’ is deprecated:
      Use XMonad.Layout.LayoutBuilder instead
   |
27 | import XMonad.Layout.LayoutBuilderP
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

XMonad/Util/WindowPropertiesRE.hs:41:1: warning: [-Wincomplete-patterns]
    Pattern match(es) are non-exhaustive
    In an equation for ‘propertyToQueryRE’:
        Patterns not matched: (Tagged _)
   |
41 | propertyToQueryRE (Title s) = title ~? s
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...

XMonad/Util/WindowPropertiesRE.hs:55:10: warning: [-Wdeprecations]
    In the use of type constructor or class ‘Predicate’
    (imported from XMonad.Layout.LayoutBuilderP):
    Deprecated: "Use XMonad.Layout.LayoutBuilder instead"
   |
55 | instance Predicate PropertyRE Window where
   |          ^^^^^^^^^

XMonad/Util/WindowPropertiesRE.hs:55:10: warning: [-Wdeprecations]
    In the use of type constructor or class ‘Predicate’
    (imported from XMonad.Layout.LayoutBuilderP):
    Deprecated: "Use XMonad.Layout.LayoutBuilder instead"
   |
55 | instance Predicate PropertyRE Window where
   |          ^^^^^^^^^
builder for '/nix/store/32ynhrmdk1hl1vkwnfcz2v0aq6zd2bhz-xmonad-extras-0.15.drv' failed with exit code 1
```
The commit that starts failing is 4e7fdb3fa6c197afaed73772ac1cdeac7bb5adff

### Steps to reproduce

`nixos-rebuild test -I nixpkgs=<home>/src/nix/nixpkgs` from master (currently 0abfaf86b667e985111b7a43eb1a614cdb3a16bb)
with a configuration including
`haskellPackages.xmobar`
and xmonad referencing xmobar + extras
```
    windowManager = {
      xmonad = {
        enable = true;
        enableContribAndExtras = true;
        extraPackages = with pkgs.haskellPackages; haskellPackages: [ xmobar ];
      };
    };
```
## Technical details
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03.git.1fb0890 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(local): `"nixpkgs-19.03pre158225.fccfc775d11"`
 - channels(root): `""`
 - nixpkgs: `<home>/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52516
