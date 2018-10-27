From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openjpeg Patching CVE-2018-7648
Date: Sat, 27 Oct 2018 14:07:48 +0000
Message-ID: <49262.c433623480@nixpkgs.nixlore.dev>
In-Reply-To: <49262@nixpkgs.nixlore.dev>
References: <49262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49262#issuecomment-433623480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49262&attempt_id=57f115b8-07fb-4379-a8f1-584cf97cc3e5)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8cjsz0sddbpym0lif6bxs1k31sr8yn6n-openjpeg-2.3.0/lib  /nix/store/8cjsz0sddbpym0lif6bxs1k31sr8yn6n-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/8cjsz0sddbpym0lif6bxs1k31sr8yn6n-openjpeg-2.3.0
checking for references to /build in /nix/store/8cjsz0sddbpym0lif6bxs1k31sr8yn6n-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/0hgy6qqkjml78l5n7q6wszan4z731r80-openjpeg-2.3.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hgy6qqkjml78l5n7q6wszan4z731r80-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/0hgy6qqkjml78l5n7q6wszan4z731r80-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/0hgy6qqkjml78l5n7q6wszan4z731r80-openjpeg-2.3.0-dev...
/nix/store/8cjsz0sddbpym0lif6bxs1k31sr8yn6n-openjpeg-2.3.0
```
