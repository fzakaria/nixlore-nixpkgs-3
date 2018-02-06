From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Tue, 06 Feb 2018 14:23:28 +0000
Message-ID: <34663.c363436863@nixpkgs.nixlore.dev>
In-Reply-To: <34663@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#issuecomment-363436863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34663&attempt_id=cd93eaba-5182-4199-8c7d-21e09d88cab0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101
shrinking /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101/bin/squashfuse_ll
shrinking /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101/bin/squashfuse
gzipping man pages under /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101/bin
patching script interpreter paths in /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101
checking for references to /build in /nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101...
/nix/store/yh8jyibnbpd7v4f58m10f8gbdlf38qsg-squashfuse-0.1.101
```
