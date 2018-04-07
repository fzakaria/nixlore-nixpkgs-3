From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: init at 0.3.0
Date: Sat, 07 Apr 2018 02:23:36 +0000
Message-ID: <38537.c379425708@nixpkgs.nixlore.dev>
In-Reply-To: <38537@nixpkgs.nixlore.dev>
References: <38537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38537#issuecomment-379425708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38537&attempt_id=b9316406-5a0c-4949-aa4b-d7ee90886319)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6hx3xjcmardfj70bc3mypikgp0is55g-nheko-0.3.0
shrinking /nix/store/g6hx3xjcmardfj70bc3mypikgp0is55g-nheko-0.3.0/bin/nheko
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6hx3xjcmardfj70bc3mypikgp0is55g-nheko-0.3.0/bin
patching script interpreter paths in /nix/store/g6hx3xjcmardfj70bc3mypikgp0is55g-nheko-0.3.0
checking for references to /build in /nix/store/g6hx3xjcmardfj70bc3mypikgp0is55g-nheko-0.3.0...
postPatchMkspecs
/nix/store/g6hx3xjcmardfj70bc3mypikgp0is55g-nheko-0.3.0
```
