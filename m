From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeltrace: 1.5.4 -> 1.5.5
Date: Wed, 28 Mar 2018 17:04:19 +0000
Message-ID: <38009.c376961494@nixpkgs.nixlore.dev>
In-Reply-To: <38009@nixpkgs.nixlore.dev>
References: <38009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38009#issuecomment-376961494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38009&attempt_id=0cc3441d-1946-4014-b130-2e712250b15f)

Attempted: babeltrace

Partial log (click to expand)
```
shrinking /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/lib/libbabeltrace-ctf-metadata.so.1.0.0
shrinking /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/lib/libbabeltrace-ctf-text.so.1.0.0
shrinking /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/lib/libbabeltrace-ctf.so.1.0.0
shrinking /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/lib/libbabeltrace.so.1.0.0
gzipping man pages under /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/lib  /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5/bin
patching script interpreter paths in /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5
checking for references to /build in /nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5...
/nix/store/cg39a6z8h3j5gvvgv1hisgbmdcy3z54q-babeltrace-1.5.5
```
