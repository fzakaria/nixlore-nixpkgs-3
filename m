From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeltrace: 1.5.5 -> 1.5.6
Date: Sun, 08 Jul 2018 10:48:13 +0000
Message-ID: <43214.c403279018@nixpkgs.nixlore.dev>
In-Reply-To: <43214@nixpkgs.nixlore.dev>
References: <43214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43214#issuecomment-403279018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43214&attempt_id=7ea3c9cd-aa6b-4bb9-86c4-e63dc35d39e1)

Attempted: babeltrace

Partial log (click to expand)
```
shrinking /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/lib/libbabeltrace-ctf-text.so.1.0.0
shrinking /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/lib/libbabeltrace-ctf-metadata.so.1.0.0
shrinking /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/lib/libbabeltrace.so.1.0.0
shrinking /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/lib/libbabeltrace-ctf.so.1.0.0
shrinking /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/lib/libbabeltrace-dummy.so.1.0.0
gzipping man pages under /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/lib  /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6/bin 
patching script interpreter paths in /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6
checking for references to /tmp/nix-build-babeltrace-1.5.6.drv-0 in /nix/store/yxcdc62l069aab5xvimnw7f9d3fz29j0-babeltrace-1.5.6...
```
