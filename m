From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 19:40:33 +0000
Message-ID: <42669.c400804822@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#issuecomment-400804822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42669&attempt_id=47a7d3e9-1241-4947-b3e5-ecf24adf321e)

Attempted: darwin.adv_cmds

Partial log (click to expand)
```
    /nix/store/1nzpp0fbbgbrm36v2sjxkjcpy9zjbw82-nixpkgs.xctoolchain/usr/bin/dsymutil /private/tmp/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/whois -o /private/tmp/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/whois.dSYM

** BUILD SUCCEEDED **
installing
post-installation fixup
gzipping man pages under /nix/store/n7bgk5p42545y5l9vkbgbp8r0p4gkcsw-adv_cmds-osx-10.11.6/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7bgk5p42545y5l9vkbgbp8r0p4gkcsw-adv_cmds-osx-10.11.6/bin
patching script interpreter paths in /nix/store/n7bgk5p42545y5l9vkbgbp8r0p4gkcsw-adv_cmds-osx-10.11.6
/nix/store/n7bgk5p42545y5l9vkbgbp8r0p4gkcsw-adv_cmds-osx-10.11.6
```
