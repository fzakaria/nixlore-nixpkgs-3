From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.3.1 -> 2.3.2
Date: Fri, 17 Aug 2018 05:36:22 +0000
Message-ID: <45189.c413762636@nixpkgs.nixlore.dev>
In-Reply-To: <45189@nixpkgs.nixlore.dev>
References: <45189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45189#issuecomment-413762636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45189&attempt_id=3e1bb477-43a6-4622-8fdc-9892bd5eb31e)

Attempted: musescore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2
shrinking /nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2/bin/mscore
gzipping man pages under /nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2/bin
patching script interpreter paths in /nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2
checking for references to /build in /nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2...
postPatchMkspecs
/nix/store/rfxb18mx1jg4ia7xqnpp6myj8wqzbdgy-musescore-2.3.2
```
