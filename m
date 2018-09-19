From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: 1.15.3 -> 1.16.0
Date: Wed, 19 Sep 2018 15:28:34 +0000
Message-ID: <46897.c422847294@nixpkgs.nixlore.dev>
In-Reply-To: <46897@nixpkgs.nixlore.dev>
References: <46897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46897#issuecomment-422847294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46897&attempt_id=a30a2795-36af-4b4a-b84a-797d4fd6ec55)

Attempted: editline

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0
shrinking /nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0/lib/libeditline.so.1.0.0
gzipping man pages under /nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0/lib
patching script interpreter paths in /nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0
checking for references to /build in /nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0...
/nix/store/zdnn2gg3g1xc8ng8l71hxk6dk8mvy6jr-editline-1.16.0
```
