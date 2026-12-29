From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Tue, 29 Dec 2026 18:41:33 +0000
Message-ID: <298509.c8196000256@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-8196000256
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an updated list; https://github.com/NixOS/nixpkgs/pull/608806 should probably reflect that:
| Package | `mainProgram` | Programs in `/bin` | Defined in |
|---|---|---|---|
| `acr-cli` | `acr-cli` | `acr` | [by-name/ac/acr-cli/package.nix:45](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ac/acr-cli/package.nix#L45) |
| `alkimia` | `onlinequoteseditor5` | `onlinequoteseditor6` | [by-name/al/alkimia/package.nix:52](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/al/alkimia/package.nix#L52) |
| `apftool-rs` | `apftool-rs` | `afptool-rs` | [by-name/ap/apftool-rs/package.nix:21](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ap/apftool-rs/package.nix#L21) |
| `bcache-tools` | `bcache-tools` | `bcache` `bcache-super-show` `make-bcache` | [by-name/bc/bcache-tools/package.nix:61](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/bc/bcache-tools/package.nix#L61) |
| `bit-logo` | `bit-logo` | `ansifonts` `bit` | [by-name/bi/bit-logo/package.nix:29](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/bi/bit-logo/package.nix#L29) |
| `bpfilter` | `bpfilter` | `bfcli` | [by-name/bp/bpfilter/package.nix:75](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/bp/bpfilter/package.nix#L75) |
| `budget-tracker-tui` | `Budget_Tracker` | `budget-tracker` | [by-name/bu/budget-tracker-tui/package.nix:35](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/bu/budget-tracker-tui/package.nix#L35) |
| `c-ascii-render` | `c-ascii-render` | `ascii_cube` | [by-name/c-/c-ascii-render/package.nix:33](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/c-/c-ascii-render/package.nix#L33) |
| `cargo-edit` | `cargo-edit` | `cargo-add` `cargo-rm` `cargo-set-version` `cargo-upgrade` | [by-name/ca/cargo-edit/package.nix:36](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ca/cargo-edit/package.nix#L36) |
| `cbor-diag` | `cbor-diag` | `cbor2diag.rb` `cbor2json.rb` `cbor2pretty.rb` `cbor2yaml.rb` `cborseq2diag.rb` `cborseq2json.rb` `cborseq2neatjson.rb` `cborseq2yaml.rb` and 7 more | [by-name/cb/cbor-diag/package.nix:33](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/cb/cbor-diag/package.nix#L33) |
| `ccacheWrapper` | `ccache-links` | `addr2line` `ar` `as` `c++` `c++filt` `cc` `cpp` `dwp` and 15 more | [build-support/cc-wrapper/default.nix:1058](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/build-support/cc-wrapper/default.nix#L1058) |
| `certi` | `certi` | `certi.py` | [by-name/ce/certi/package.nix:34](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ce/certi/package.nix#L34) |
| `cgterm` | `cg-term` | `cgchat` `cgedit` `cgterm` | [by-name/cg/cgterm/package.nix:29](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/cg/cgterm/package.nix#L29) |
| `chirpstack-concentratord` | `chirpstack-concentratord` | `chirpstack-concentratord-2g4` `chirpstack-concentratord-sx1301` `chirpstack-concentratord-sx1302` `gateway-id` `gateway-location` | [by-name/ch/chirpstack-concentratord/package.nix:38](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ch/chirpstack-concentratord/package.nix#L38) |
| `civicrm` | `civicrm` | `givi` `regen.sh` `setup.sh` | [by-name/ci/civicrm/package.nix:44](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ci/civicrm/package.nix#L44) |
| `clean` | `clean` | `clm` `htoclean` | [by-name/cl/clean/package.nix:62](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/cl/clean/package.nix#L62) |
| `clojure-mcp-light` | `clojure-mcp-light` | `clj-nrepl-eval` `clj-paren-repair` `clj-paren-repair-claude-hook` | [by-name/cl/clojure-mcp-light/package.nix:68](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/cl/clojure-mcp-light/package.nix#L68) |
| `cloudrecon` | `cloudrecon` | `CloudRecon` | [by-name/cl/cloudrecon/package.nix:26](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/cl/cloudrecon/package.nix#L26) |
| `color-transformation-language` | `ctl` | `ctlrender` `exr_ctl_exr` `exrdpx` | [by-name/co/color-transformation-language/package.nix:30](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/co/color-transformation-language/package.nix#L30) |
| `connmanMinimal` | `connmanctl` | `connmand` `connmand-wait-online` | [by-name/co/connman/package.nix:191](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/co/connman/package.nix#L191) |
| `corundum` | `corundum` | `corundum-skel` | [by-name/co/corundum/package.nix:15](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/co/corundum/package.nix#L15) |
| `ctagsWrapped` | `ctags` | `ctags-816-wrapped` | [by-name/ct/ctagsWrapped/package.nix:22](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ct/ctagsWrapped/package.nix#L22) |
| `cubyz` | `cubyz` | `Cubyz` | [by-name/cu/cubyz/package.nix:113](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/cu/cubyz/package.nix#L113) |
| `ddccontrol-dbgen` | `ddccontrol` | `ddccontrol-dbgen` | [by-name/dd/ddccontrol/package.nix:79](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/dd/ddccontrol/package.nix#L79) |
| `dillo-plus` | `dillo` | `dillo-install-hyphenation` `dillo-plus` `dpid-plus` `dpidc-plus` | [by-name/di/dillo-plus/package.nix:59](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/di/dillo-plus/package.nix#L59) |
| `discord-rich-presence-plex` | `discord-rich-presence-plex` | `drpp` | [by-name/di/discord-rich-presence-plex/package.nix:51](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/di/discord-rich-presence-plex/package.nix#L51) |
| `distccWrapper` | `distcc-links` | `addr2line` `ar` `as` `c++` `c++filt` `cc` `dwp` `elfedit` and 14 more | [build-support/cc-wrapper/default.nix:1058](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/build-support/cc-wrapper/default.nix#L1058) |
| `dmsdos` | `dmsdos` | `cvflist` `cvftest` `dcread` `dmsdosfsck` `mcdmsdos` | [by-name/dm/dmsdos/package.nix:35](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/dm/dmsdos/package.nix#L35) |
| `dnsdiag` | `dnsdiag` | `dnseval` `dnsping` `dnstraceroute` | [by-name/dn/dnsdiag/package.nix:39](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/dn/dnsdiag/package.nix#L39) |
| `dps8m` | `dps8m` | `cardutil` `dps8` `prt2pdf` `punutil` `tap2raw` | [by-name/dp/dps8m/package.nix:41](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/dp/dps8m/package.nix#L41) |
| `druid` | `druid` | `broker.sh` `coordinator.sh` `dsql` `dsql-main-py2` `dsql-main-py3` `dump-segment` `generate-example-metrics` `greet` and 29 more | [by-name/dr/druid/package.nix:71](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/dr/druid/package.nix#L71) |
| `elmPackages.elm-wrap` | `wrap` | `elm-wrap` | [development/compilers/elm/packages/elm-wrap/default.nix:44](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/compilers/elm/packages/elm-wrap/default.nix#L44) |
| `exiflooter` | `exiflooter` | `exifLooter` | [by-name/ex/exiflooter/package.nix:26](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ex/exiflooter/package.nix#L26) |
| `eyewitness` | `eye-witness` | `eyewitness` | [by-name/ey/eyewitness/package.nix:68](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ey/eyewitness/package.nix#L68) |
| `firezone-gui-client` | `firezone-gui-client` | `firezone-client-gui` `firezone-client-tunnel` | [by-name/fi/firezone-gui-client/package.nix:164](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/fi/firezone-gui-client/package.nix#L164) |
| `frequest` | `frequest` | `FRequest` | [by-name/fr/frequest/package.nix:68](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/fr/frequest/package.nix#L68) |
| `garmindb` | `garmindb` | `fitbit.py` `garmindb_bug_report.py` `garmindb_checkup.py` `garmindb_cli.py` `mshealth.py` | [by-name/ga/garmindb/package.nix:70](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ga/garmindb/package.nix#L70) |
| `gfal2` | `gfal2` | `gfal2_version` | [by-name/gf/gfal2/package.nix:170](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gf/gfal2/package.nix#L170) |
| `gh-review-conductor` | `gh-prreview` | `gh-review-responder` | [by-name/gh/gh-review-conductor/package.nix:35](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gh/gh-review-conductor/package.nix#L35) |
| `gimagereader` | `gImageReader` | `gimagereader-gtk` | [by-name/gi/gimagereader/package.nix:103](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gi/gimagereader/package.nix#L103) |
| `gimagereader-qt` | `gImageReader-qt6` | `gimagereader-qt6` | [by-name/gi/gimagereader/package.nix:103](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gi/gimagereader/package.nix#L103) |
| `git-buildpackage` | `git-buildpackage` | `gbp` `gbp-builder-mock` `git-pbuilder` | [by-name/gi/git-buildpackage/package.nix:111](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gi/git-buildpackage/package.nix#L111) |
| `gnat-bootstrap` | `gnat-bootstrap` | `addr2line` `ar` `as` `c++` `c++filt` `cc` `cpp` `dwp` and 25 more | [build-support/cc-wrapper/default.nix:1058](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/build-support/cc-wrapper/default.nix#L1058) |
| `go365` | `Go365` | `go365` | [by-name/go/go365/package.nix:26](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/go/go365/package.nix#L26) |
| `godot3-mono` | `godot3` | `godot3-mono` `libmonosgen-2.0.so` | [development/tools/godot/3/default.nix:199](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/tools/godot/3/default.nix#L199) |
| `golden-cheetah-bin` | `golden-cheetah` | `GoldenCheetah` | [by-name/go/golden-cheetah-bin/package.nix:16](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/go/golden-cheetah-bin/package.nix#L16) |
| `graalvmPackages.graalpy` | `js` | `graalpy` `graalpy-config` `python` `python3` | [development/compilers/graalvm/community-edition/buildGraalvmProduct.nix:87](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix#L87) |
| `graphicsmagick-imagemagick-compat` | `gm` | `animate` `composite` `conjure` `convert` `display` `identify` `import` `mogrify` and 1 more | [by-name/gr/graphicsmagick/imagemagick-compat.nix:52](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gr/graphicsmagick/imagemagick-compat.nix#L52) |
| `graphpython` | `graphpython` | `Graphpython` | [by-name/gr/graphpython/package.nix:38](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gr/graphpython/package.nix#L38) |
| `greaseweazle` | `greaseweazle` | `gw` | [by-name/gr/greaseweazle/package.nix:37](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/gr/greaseweazle/package.nix#L37) |
| `http-scanner` | `http-scanner` | `kafka-http-scanner` | [by-name/ht/http-scanner/package.nix:28](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ht/http-scanner/package.nix#L28) |
| `hyper-cmd-utils` | `hyper-cmd-utils` | `hyper-cmd-util-keygen` | [by-name/hy/hyper-cmd-utils/package.nix:52](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/hy/hyper-cmd-utils/package.nix#L52) |
| `hyprwire` | `hyprwire` | `hyprwire-scanner` | [by-name/hy/hyprwire/package.nix:39](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/hy/hyprwire/package.nix#L39) |
| `i2p` | `i2prouter-plain` | `i2prouter` | [by-name/i2/i2p/package.nix:118](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/i2/i2p/package.nix#L118) |
| `icalendar-anonymizer` | `icalendar-anonymizer` | `icalendar-anonymize` `icalendar-anonymizer-web` `ican` | [by-name/ic/icalendar-anonymizer/package.nix:85](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ic/icalendar-anonymizer/package.nix#L85) |
| `iconic` | `folder_icon` | `Iconic` | [by-name/ic/iconic/package.nix:63](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ic/iconic/package.nix#L63) |
| `impactor` | `impactor` | `plumeimpactor` | [by-name/im/impactor/package.nix:103](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/im/impactor/package.nix#L103) |
| `intel-compute-runtime-legacy1` | `ocloc` | `ocloc-24.35.1` | [by-name/in/intel-compute-runtime-legacy1/package.nix:98](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix#L98) |
| `kittycad-kcl-lsp` | `kittycad-kcl-lsp` | `kcl-language-server` | [by-name/ki/kittycad-kcl-lsp/package.nix:24](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix#L24) |
| `klibcShrunk` | `klcc` | `cat` `chroot` `cpio` `dd` `dmesg` `false` `fstype` `gunzip` and 30 more | [os-specific/linux/klibc/default.nix:63](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/os-specific/linux/klibc/default.nix#L63) |
| `labplot` | `labplot2` | `labplot` | [by-name/la/labplot/package.nix:87](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/la/labplot/package.nix#L87) |
| `libcanberra` | `canberra-gtk-play` | `canberra-boot` | [by-name/li/libcanberra/package.nix:84](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/li/libcanberra/package.nix#L84) |
| `libgpg-error` | `gen-posix-lock-obj` | `gpg-error` `gpg-error-config` `gpgrt-config` `yat2m` | [by-name/li/libgpg-error/package.nix:112](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/li/libgpg-error/package.nix#L112) |
| `libssc` | `libssc` | `ssccli` | [by-name/li/libssc/package.nix:45](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/li/libssc/package.nix#L45) |
| `libtexprintf` | `libtexprintf` | `utfstringinfo` `utftex` | [by-name/li/libtexprintf/package.nix:29](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/li/libtexprintf/package.nix#L29) |
| `libtransmission_4` | `transmission-cli` | `transmission-create` `transmission-edit` `transmission-remote` `transmission-show` | [by-name/tr/transmission_4/package.nix:259](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/tr/transmission_4/package.nix#L259) |
| `linphonePackages.belle-sip` | `belle_sip_tester` | `belle-sip-tester` | [applications/networking/instant-messengers/linphone/belle-sip/default.nix:61](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/applications/networking/instant-messengers/linphone/belle-sip/default.nix#L61) |
| `linphonePackages.ortp` | `ortp_tester` | `ortp-tester` | [applications/networking/instant-messengers/linphone/ortp/default.nix:14](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/applications/networking/instant-messengers/linphone/ortp/default.nix#L14) |
| `lndhub-go` | `lndhub.go` | `invoice-republishing` `payment-reconciliation` `server` | [by-name/ln/lndhub-go/package.nix:23](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ln/lndhub-go/package.nix#L23) |
| `lxqt.lxqt-build-tools` | `lxqt-transupdate` | `lxqt2-transupdate` | [desktops/lxqt/lxqt-build-tools/default.nix:70](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/desktops/lxqt/lxqt-build-tools/default.nix#L70) |
| `mandelbrot-cli` | `mandelbrot-cli` | `mandelbrot_cli` | [by-name/ma/mandelbrot-cli/package.nix:21](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ma/mandelbrot-cli/package.nix#L21) |
| `mkvtoolnix-cli` | `mkvtoolnix` | `mkvextract` `mkvinfo` `mkvmerge` `mkvpropedit` | [by-name/mk/mkvtoolnix/package.nix:139](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/mk/mkvtoolnix/package.nix#L139) |
| `ms-teams-cli` | `ms-teams-cli` | `teams` | [by-name/ms/ms-teams-cli/package.nix:56](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ms/ms-teams-cli/package.nix#L56) |
| `mupdf-headless` | `mupdf` | `mutool` | [by-name/mu/mupdf/package.nix:303](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/mu/mupdf/package.nix#L303) |
| `nagiosPlugins.check_wmi_plus` | `check_wmi_plus` | `check_wmi_plus.pl` `check_wmi_plus_help.pl` `event_generic.pl` | [servers/monitoring/nagios-plugins/check_wmi_plus/default.nix:100](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix#L100) |
| `noseyparker` | `noseyparker` | `noseyparker-cli` | [by-name/no/noseyparker/package.nix:90](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/no/noseyparker/package.nix#L90) |
| `nvmetcfg` | `nvmetcfg` | `nvmet` | [by-name/nv/nvmetcfg/package.nix:26](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/nv/nvmetcfg/package.nix#L26) |
| `ocamlPackages.decompress` | `decompress.pipe` | `decompress` | [development/ocaml-modules/decompress/default.nix:43](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/ocaml-modules/decompress/default.nix#L43) |
| `opa-envoy-plugin` | `opa` | `opa-envoy-plugin` | [by-name/op/opa-envoy-plugin/package.nix:70](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/op/opa-envoy-plugin/package.nix#L70) |
| `open-scq30` | `open-scq30` | `openscq30` `openscq30-gui` | [by-name/op/open-scq30/package.nix:90](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/op/open-scq30/package.nix#L90) |
| `openvas-scanner` | `openvas-scanner` | `openvas` `openvas-nasl` `openvas-nasl-lint` | [by-name/op/openvas-scanner/package.nix:87](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/op/openvas-scanner/package.nix#L87) |
| `paperless-asn-qr-codes` | `paperless-asn-qr-codes` | `paperless-asn-qr-code` | [by-name/pa/paperless-asn-qr-codes/package.nix:37](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/pa/paperless-asn-qr-codes/package.nix#L37) |
| `paralus-cli` | `paralus` | `cli` | [by-name/pa/paralus-cli/package.nix:28](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/pa/paralus-cli/package.nix#L28) |
| `passwdqc` | `passwdqc` | `pwqcheck` `pwqfilter` `pwqgen` | [by-name/pa/passwdqc/package.nix:65](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/pa/passwdqc/package.nix#L65) |
| `perl5Packages.AppFatPackerSimple` | `Simple.pm` | `fatpack-simple` | [top-level/perl-packages.nix:1200](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/top-level/perl-packages.nix#L1200) |
| `perl5Packages.DistributionMetadata` | `Metadata.pm` | `which-meta` | [top-level/perl-packages.nix:11375](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/top-level/perl-packages.nix#L11375) |
| `perl5Packages.PDL` | `pdl2` | `pdl` `pdldoc` `perldl` `pptemplate` | [top-level/perl-packages.nix:28131](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/top-level/perl-packages.nix#L28131) |
| `perl5Packages.Swim` | `swin` | `swim` | [top-level/perl-packages.nix:32664](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/top-level/perl-packages.nix#L32664) |
| `pgraphs` | `pgraphs` | `pgraph` | [by-name/pg/pgraphs/package.nix:22](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/pg/pgraphs/package.nix#L22) |
| `pkarr` | `pkarr-server` | `bundle_pkarr_npm` `pkarr-relay` | [by-name/pk/pkarr/package.nix:20](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/pk/pkarr/package.nix#L20) |
| `pqc-scanner` | `pqc-scanner` | `pqc-audit` `pqc-audit-mcp` | [development/python-modules/pqc-audit/default.nix:49](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/pqc-audit/default.nix#L49) |
| `prisma-engines_6` | `prisma` | `prisma-fmt` `query-engine` `schema-engine` | [by-name/pr/prisma-engines_6/package.nix:74](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/pr/prisma-engines_6/package.nix#L74) |
| `python314Packages.cartopy` | `feature_download` | `cartopy_feature_download` | [development/python-modules/cartopy/default.nix:105](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/cartopy/default.nix#L105) |
| `python314Packages.inscriptis` | `inscript.py` | `inscript` `inscriptis-api` | [development/python-modules/inscriptis/default.nix:45](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/inscriptis/default.nix#L45) |
| `python314Packages.numpydoc` | `validate-docstrings` | `numpydoc` | [development/python-modules/numpydoc/default.nix:63](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/numpydoc/default.nix#L63) |
| `python314Packages.openstacksdk` | `openstack` | `openstack-inventory` | [development/python-modules/openstacksdk/default.nix:96](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/openstacksdk/default.nix#L96) |
| `python314Packages.peewee` | `pwiz.py` | `pwiz` `pwmigrate` | [development/python-modules/peewee/default.nix:54](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/peewee/default.nix#L54) |
| `python314Packages.peewee_3` | `pwiz.py` | `pwiz` | [development/python-modules/peewee/3.nix:54](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/peewee/3.nix#L54) |
| `python314Packages.python-mystrom` | `mystrom` | `pymystrom` | [development/python-modules/python-mystrom/default.nix:45](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/python-mystrom/default.nix#L45) |
| `python314Packages.tailscale` | `tailscale` | `tailscale-api` | [development/python-modules/tailscale/default.nix:65](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/tailscale/default.nix#L65) |
| `python314Packages.transformers` | `transformers-cli` | `transformers` | [development/python-modules/transformers/default.nix:218](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/development/python-modules/transformers/default.nix#L218) |
| `qemu_xen` | `qemu-kvm` | `elf2dmp` `qemu-edid` `qemu-ga` `qemu-img` `qemu-io` `qemu-nbd` `qemu-pr-helper` `qemu-storage-daemon` and 2 more | [by-name/qe/qemu/package.nix:450](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/qe/qemu/package.nix#L450) |
| `qlever` | `qlever` | `qlever-index` `qlever-server` | [by-name/ql/qlever/package.nix:195](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ql/qlever/package.nix#L195) |
| `restic-browser` | `restic-browser` | `Restic-Browser` | [by-name/re/restic-browser/package.nix:64](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/re/restic-browser/package.nix#L64) |
| `riemann-tools` | `riemann-tools` | `riemann-apache-status` `riemann-bench` `riemann-cloudant` `riemann-consul` `riemann-dir-files-count` `riemann-dir-space` `riemann-diskstats` `riemann-fd` and 12 more | [by-name/ri/riemann-tools/package.nix:36](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ri/riemann-tools/package.nix#L36) |
| `scss-lint` | `scss_lint` | `scss-lint` | [by-name/sc/scss-lint/package.nix:15](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/sc/scss-lint/package.nix#L15) |
| `sharedown` | `Sharedown` | `sharedown` | [by-name/sh/sharedown/package.nix:97](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/sh/sharedown/package.nix#L97) |
| `snowcrash` | `SNOWCRASH` | `snowcrash` | [by-name/sn/snowcrash/package.nix:28](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/sn/snowcrash/package.nix#L28) |
| `solana-agave` | `agave` | `agave-install` `agave-install-init` `agave-store-histogram` `agave-validator` `agave-watchtower` `gen-syscall-list` `proto` `rbpf-cli` and 10 more | [by-name/so/solana-agave/package.nix:90](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/so/solana-agave/package.nix#L90) |
| `ssh-copy-id` | `ssh` | `ssh-copy-id` | [by-name/ss/ssh-copy-id/package.nix:16](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ss/ssh-copy-id/package.nix#L16) |
| `stable-diffusion-cpp` | `sd` | `sd-cli` `sd-server` | [by-name/st/stable-diffusion-cpp/package.nix:133](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/st/stable-diffusion-cpp/package.nix#L133) |
| `tang` | `tangd` | `tang-show-keys` | [by-name/ta/tang/package.nix:70](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ta/tang/package.nix#L70) |
| `taskjuggler` | `taskjuggler` | `tj3` `tj3client` `tj3d` `tj3man` `tj3ss_receiver` `tj3ss_sender` `tj3ts_receiver` `tj3ts_sender` and 2 more | [by-name/ta/taskjuggler/package.nix:27](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ta/taskjuggler/package.nix#L27) |
| `teler` | `teler.app` | `teler` | [by-name/te/teler/package.nix:30](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/te/teler/package.nix#L30) |
| `terraform-landscape` | `terraform_landscape` | `landscape` | [by-name/te/terraform-landscape/package.nix:16](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/te/terraform-landscape/package.nix#L16) |
| `toluapp` | `tolua++` | `toluapp` | [by-name/to/toluapp/package.nix:39](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/to/toluapp/package.nix#L39) |
| `topfew` | `tf` | `topfew` | [by-name/to/topfew/package.nix:34](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/to/topfew/package.nix#L34) |
| `trickest-cli` | `trickest` | `trickest-cli` | [by-name/tr/trickest-cli/package.nix:26](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/tr/trickest-cli/package.nix#L26) |
| `ucblogo` | `ucblogo-code` | `ucblogo` | [by-name/uc/ucblogo/package.nix:37](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/uc/ucblogo/package.nix#L37) |
| `unhide` | `unhide` | `unhide-linux` `unhide-posix` `unhide-tcp` `unhide_rb` | [by-name/un/unhide/package.nix:56](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/un/unhide/package.nix#L56) |
| `unhide-gui` | `unhide-gui` | `unhideGui` | [by-name/un/unhide-gui/package.nix:52](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/un/unhide-gui/package.nix#L52) |
| `units-llnl` | `units-llnl` | `units_convert` | [by-name/un/units-llnl/package.nix:34](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/un/units-llnl/package.nix#L34) |
| `valuta` | `currencyconverter` | `valuta` | [by-name/va/valuta/package.nix:65](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/va/valuta/package.nix#L65) |
| `virtualboxHeadless` | `VirtualBox` | `VBoxBalloonCtrl` `VBoxHeadless` `VBoxManage` | [by-name/vi/virtualbox/package.nix:424](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/vi/virtualbox/package.nix#L424) |
| `vscode-solidity-server` | `solidity-language-server` | `vscode-solidity-server` | [by-name/vs/vscode-solidity-server/package.nix:31](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/vs/vscode-solidity-server/package.nix#L31) |
| `wappalyzergo` | `wappalyzergo` | `update-fingerprints` | [by-name/wa/wappalyzergo/package.nix:25](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/wa/wappalyzergo/package.nix#L25) |
| `xcode-install` | `xcode-install` | `xcversion` | [by-name/xc/xcode-install/package.nix:15](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/xc/xcode-install/package.nix#L15) |
| `xvfb` | `X` | `Xvfb` | [by-name/xv/xvfb/package.nix:109](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/xv/xvfb/package.nix#L109) |
| `yggdrasil-ng` | `telemt` | `yggdrasil` | [by-name/yg/yggdrasil-ng/package.nix:23](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/yg/yggdrasil-ng/package.nix#L23) |
| `zenmap` | `nmap` | `ndiff` `su-to-zenmap.sh` `zenmap` | [by-name/ze/zenmap/package.nix:75](https://github.com/NixOS/nixpkgs/blob/c4761e97a7a1219b83355ea42658cecc5f6d9b40/pkgs/by-name/ze/zenmap/package.nix#L75) |


I got this via
```python
#!/usr/bin/env python3
import argparse
import collections
import json
import sqlite3
import subprocess
import sys
from pathlib import Path

MAIN_PROGRAMS = """
nixpkgs: attrs:
let
  pkgs = import nixpkgs { system = "x86_64-linux"; overlays = [ ]; config = { }; };
  inherit (pkgs) lib;
in
lib.genAttrs attrs (attr:
  let meta = (lib.getAttrFromPath (lib.splitString "." attr) pkgs).meta or { };
  in [ (meta.mainProgram or null) (meta.position or "") ])
"""


def run(*command, stdin=None):
    p = subprocess.run(command, check=False, input=stdin, stdout=subprocess.PIPE, text=True)
    if p.returncode:
        sys.exit(f"{command[0]} failed, see above")
    return p.stdout


ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
ap.add_argument("channel", nargs="?", default="nixos-unstable",
                help="channel name, or path of an unpacked channel (default: %(default)s)")
channel = ap.parse_args().channel
if not Path(channel).is_dir():
    url = f"https://channels.nixos.org/{channel}/nixexprs.tar.xz"
    channel = run("nix-prefetch-url", "--unpack", "--print-path", url).splitlines()[-1]
nixpkgs = Path(channel).resolve()
if not (nixpkgs / "programs.sqlite").exists():
    sys.exit(f"{nixpkgs} has no programs.sqlite; only nixos-* channels do")

programs = collections.defaultdict(list)
for attr, program in sqlite3.connect(f"file:{nixpkgs}/programs.sqlite?immutable=1", uri=True).execute(
        "select package, name from Programs where system = 'x86_64-linux'"
        " and package not like 'tests.%' and name not like '.%' order by name"):
    programs[attr].append(program)

attrs = " ".join(map(json.dumps, programs))
evaluated = json.loads(run("nix-instantiate", "--eval", "--strict", "--json", "-",
                           stdin=f"({MAIN_PROGRAMS}) {json.dumps(str(nixpkgs))} [ {attrs} ]"))

broken = {}
for attr in sorted(programs, key=lambda attr: (len(attr), attr)):
    program, position = evaluated[attr]
    if program and program not in programs[attr] and "ruby-modules/gem/" not in position:
        broken.setdefault((position.removeprefix(f"{nixpkgs}/"), program), attr)

print("attr", "mainProgram", "programs", "position", sep="\t")
for (position, program), attr in sorted(broken.items(), key=lambda item: item[1]):
    print(attr, program, " ".join(programs[attr]), position, sep="\t")
```
