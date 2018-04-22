From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: unstable-2018-03-21 -> unstable-2018-04-16
Date: Sun, 22 Apr 2018 15:08:18 +0000
Message-ID: <39145.c383388211@nixpkgs.nixlore.dev>
In-Reply-To: <39145@nixpkgs.nixlore.dev>
References: <39145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39145#issuecomment-383388211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39145&attempt_id=5a903dd0-89c4-4c0f-817b-0ce389c1d09a)

Attempted: slstatus

Partial log (click to expand)
```
chmod 644 "/nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16/share/man/man1/slstatus.1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16
shrinking /nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16/bin/slstatus
gzipping man pages under /nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16/bin
patching script interpreter paths in /nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16
checking for references to /build in /nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16...
/nix/store/ggiwb5b06db82fd87wnzqc6sxq4lyh0a-slstatus-unstable-2018-04-16
```
