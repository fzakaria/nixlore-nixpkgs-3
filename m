From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcbuild refactor
Date: Mon, 09 Jul 2018 19:09:39 +0000
Message-ID: <43256.c403588263@nixpkgs.nixlore.dev>
In-Reply-To: <43256@nixpkgs.nixlore.dev>
References: <43256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43256#issuecomment-403588263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43256&attempt_id=38cf359f-7417-4ef8-8105-d8f2b3b7bf54)

Attempted: darwin.adv_cmds

The following builds were skipped because they don't evaluate on x86_64-darwin: unixtools

Partial log (click to expand)
```
    export PATH=/nix/store/g09k9js3anfbcg43zqs4yq8zvcdcw7y4-Platforms/MacOSX.platform/Developer/usr/bin:/nix/store/g09k9js3anfbcg43zqs4yq8zvcdcw7y4-Platforms/MacOSX.platform/usr/local/bin:/nix/store/g09k9js3anfbcg43zqs4yq8zvcdcw7y4-Platforms/MacOSX.platform/usr/bin:/nix/store/g09k9js3anfbcg43zqs4yq8zvcdcw7y4-Platforms/MacOSX.platform/usr/local/bin:/nix/store/k20kg2m6b1qnrm95b87fis5767cmaziy-Toolchains/XcodeDefault.xctoolchain/usr/bin:/nix/store/k20kg2m6b1qnrm95b87fis5767cmaziy-Toolchains/XcodeDefault.xctoolchain/usr/libexec:/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre/usr/bin:/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre/usr/local/bin:/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre/Tools:/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre/bin:/nix/store/k20kg2m6b1qnrm95b87fis5767cmaziy-Toolchains/XcodeDefault.xctoolchain/usr/bin:/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin:/nix/store/bcl9zj60h52p47dy85s326mdrqx52417-clang-5.0.2/bin:/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin:/nix/store/qk4fdnzkr8r0gihgyps7x07cpyffvkmy-cctools-binutils-darwin-wrapper/bin:/nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin:/nix/store/qr7cj3ip4anzjqx4xgs228jb22zjvc7g-ncurses-6.1-dev/bin:/nix/store/3mrldk4v82yjzh2ycnx8wnycpqmahar8-ncurses-6.1/bin:/nix/store/58xlgxhyzypr382m9fln821adlz4v2kr-findutils-4.6.0/bin:/nix/store/7v2pjilrdvy68a6xrvw72yifqx395x42-diffutils-3.6/bin:/nix/store/kbgg9i4gd3f0n2418yww8s4grqx37gak-gnused-4.5/bin:/nix/store/g9b1s04vm9fwb67hr5zfva3lq52wjdrc-gnugrep-3.1/bin:/nix/store/9plisrv0jva3wq0m5fj2b4nfr42p1858-gawk-4.2.1/bin:/nix/store/cj0pwxwmzfsq4mwjfsiw1aqgq7458v1q-gnutar-1.30/bin:/nix/store/dglgzx6kc2r0ifmxcsrkcr9xy1rnihgj-gzip-1.9/bin:/nix/store/d7nz5zrga643vj72vwnqf4zkig8wlxm9-bzip2-1.0.6.0.1-bin/bin:/nix/store/bgx7fdb9rjwwq4dcyw08a300w43mw5hh-gnumake-4.2.1/bin:/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin:/nix/store/va635mxp5cxn3ad1a4dpbp574p49m0mg-patch-2.7.6/bin:/nix/store/0l4wbb28gzc42gsd1xvsmmwc0770aqkc-xz-5.2.4-bin/bin
    /nix/store/k20kg2m6b1qnrm95b87fis5767cmaziy-Toolchains/XcodeDefault.xctoolchain/usr/bin/dsymutil /private/tmp/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/whois -o /private/tmp/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/whois.dSYM

** BUILD SUCCEEDED **
installing
post-installation fixup
gzipping man pages under /nix/store/xlj670qap1y8ypj2yncizknwpzm34iq9-adv_cmds-osx-10.11.6/share/man/
strip is /nix/store/k20kg2m6b1qnrm95b87fis5767cmaziy-Toolchains/XcodeDefault.xctoolchain/usr/bin/strip
stripping (with command strip and flags -S) in /nix/store/xlj670qap1y8ypj2yncizknwpzm34iq9-adv_cmds-osx-10.11.6/bin
patching script interpreter paths in /nix/store/xlj670qap1y8ypj2yncizknwpzm34iq9-adv_cmds-osx-10.11.6
```
