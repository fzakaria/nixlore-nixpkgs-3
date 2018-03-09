From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: 1.0.14 -> 1.0.17
Date: Fri, 09 Mar 2018 00:27:35 +0000
Message-ID: <36586.c371672229@nixpkgs.nixlore.dev>
In-Reply-To: <36586@nixpkgs.nixlore.dev>
References: <36586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36586#issuecomment-371672229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36586&attempt_id=3f0ade2a-46bb-4efd-a60f-e4ee057da418)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17
shrinking /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/bin/toast
shrinking /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/bin/tcat
shrinking /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/bin/untoast
shrinking /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/lib/libgsm.so
gzipping man pages under /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/lib  /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17/bin
patching script interpreter paths in /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17
checking for references to /build in /nix/store/cikcvld2cd32if9qgc3ilvvb7iksds3c-gsm-1.0.17...
```
