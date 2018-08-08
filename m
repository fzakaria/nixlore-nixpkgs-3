From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lftp: 4.8.3 -> 4.8.4
Date: Wed, 08 Aug 2018 20:56:27 +0000
Message-ID: <44754.c411549526@nixpkgs.nixlore.dev>
In-Reply-To: <44754@nixpkgs.nixlore.dev>
References: <44754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44754#issuecomment-411549526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44754&attempt_id=1171f714-63f4-43b9-a173-335a2e59d3bf)

Attempted: lftp

Partial log (click to expand)
```
gzipping man pages under /nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/lib  /nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/bin
patching script interpreter paths in /nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4
/nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/bin/lftpget: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/share/lftp/xdg-move: interpreter directive changed from "/bin/bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/share/lftp/import-netscape: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4/share/lftp/import-ncftp: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4...
/nix/store/lccjgkk4zf74yxwqbf2hig5djdl4ykbl-lftp-4.8.4
```
