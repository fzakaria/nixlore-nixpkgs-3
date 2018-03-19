From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.12.3 -> 1.14.2
Date: Mon, 19 Mar 2018 00:34:08 +0000
Message-ID: <37343.c374071099@nixpkgs.nixlore.dev>
In-Reply-To: <37343@nixpkgs.nixlore.dev>
References: <37343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37343#issuecomment-374071099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37343&attempt_id=92eb3aa4-831a-4788-841d-39f9d9d49de5)

Attempted: libv4l

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwa7mvfsaqp14763pba6a71scsf1cxpc-v4l-utils-1.14.2/lib
patching script interpreter paths in /nix/store/iwa7mvfsaqp14763pba6a71scsf1cxpc-v4l-utils-1.14.2
checking for references to /build in /nix/store/iwa7mvfsaqp14763pba6a71scsf1cxpc-v4l-utils-1.14.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/mrzk0jidbi0d22pdfky8clj4z4ra8vv7-v4l-utils-1.14.2-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mrzk0jidbi0d22pdfky8clj4z4ra8vv7-v4l-utils-1.14.2-dev/lib
patching script interpreter paths in /nix/store/mrzk0jidbi0d22pdfky8clj4z4ra8vv7-v4l-utils-1.14.2-dev
checking for references to /build in /nix/store/mrzk0jidbi0d22pdfky8clj4z4ra8vv7-v4l-utils-1.14.2-dev...
/nix/store/iwa7mvfsaqp14763pba6a71scsf1cxpc-v4l-utils-1.14.2
```
