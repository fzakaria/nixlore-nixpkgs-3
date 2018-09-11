From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 22:21:03 +0000
Message-ID: <46362.c420445830@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420445830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=a81b3e88-5a11-488f-8d6c-82bf29e64484)

Attempted: alacritty

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/49liwkbackpkin2f3g0xm9iqchwfkk7n-alacritty-unstable-2018-08-05/share/man/
strip is /nix/store/rf59n87kcrrnrnw3l3s94q879m8vaspm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/49liwkbackpkin2f3g0xm9iqchwfkk7n-alacritty-unstable-2018-08-05/bin
patching script interpreter paths in /nix/store/49liwkbackpkin2f3g0xm9iqchwfkk7n-alacritty-unstable-2018-08-05
checking for references to /build in /nix/store/49liwkbackpkin2f3g0xm9iqchwfkk7n-alacritty-unstable-2018-08-05...
strip is /nix/store/rf59n87kcrrnrnw3l3s94q879m8vaspm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xq3rgwcimb9m3w785hljy41nyzhqg8gs-alacritty-unstable-2018-08-05-terminfo
checking for references to /build in /nix/store/xq3rgwcimb9m3w785hljy41nyzhqg8gs-alacritty-unstable-2018-08-05-terminfo...
/nix/store/49liwkbackpkin2f3g0xm9iqchwfkk7n-alacritty-unstable-2018-08-05
```
