From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.2 -> 1.12.3
Date: Sat, 05 May 2018 19:07:21 +0000
Message-ID: <40008.c386827909@nixpkgs.nixlore.dev>
In-Reply-To: <40008@nixpkgs.nixlore.dev>
References: <40008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40008#issuecomment-386827909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40008&attempt_id=74c8b9e6-f010-41b9-8028-67f0f05e1f8f)

Attempted: liferea

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3
shrinking /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/bin/.liferea-wrapped
shrinking /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/lib/liferea/web-extension/liblifereawebextension.so
gzipping man pages under /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/lib  /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/bin
patching script interpreter paths in /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3
/nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/bin/.liferea-add-feed-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3...
/nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3
```
