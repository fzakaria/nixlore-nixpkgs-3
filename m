From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli53: 0.4.4 -> 0.8.12
Date: Sun, 19 Aug 2018 22:39:05 +0000
Message-ID: <44130.c414161031@nixpkgs.nixlore.dev>
In-Reply-To: <44130@nixpkgs.nixlore.dev>
References: <44130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44130#issuecomment-414161031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44130&attempt_id=14d27b05-f197-47a7-8225-d41bf1524617)

Attempted: cli53

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rzkh45wmkzkz6bckdfxw2ffvl7pm98v6-cli53-0.8.12-bin
shrinking /nix/store/rzkh45wmkzkz6bckdfxw2ffvl7pm98v6-cli53-0.8.12-bin/bin/cli53
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzkh45wmkzkz6bckdfxw2ffvl7pm98v6-cli53-0.8.12-bin/bin
patching script interpreter paths in /nix/store/rzkh45wmkzkz6bckdfxw2ffvl7pm98v6-cli53-0.8.12-bin
checking for references to /build in /nix/store/rzkh45wmkzkz6bckdfxw2ffvl7pm98v6-cli53-0.8.12-bin...
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
/nix/store/rzkh45wmkzkz6bckdfxw2ffvl7pm98v6-cli53-0.8.12-bin
```
