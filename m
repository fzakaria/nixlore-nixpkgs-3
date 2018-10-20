From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc2 -> 2.0.0-rc3
Date: Sat, 20 Oct 2018 15:10:17 +0000
Message-ID: <48751.c431589771@nixpkgs.nixlore.dev>
In-Reply-To: <48751@nixpkgs.nixlore.dev>
References: <48751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48751#issuecomment-431589771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48751&attempt_id=4f8bc4d3-30a8-41d0-a548-d57bb1b6b7e0)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/lib/libfreerdp-client2.so.2.0.0
shrinking /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/lib/libuwac0.so.0.0.1
shrinking /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/lib/libfreerdp2.so.2.0.0
shrinking /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/lib/libwinpr-tools2.so.2.0.0
shrinking /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/lib/libwinpr2.so.2.0.0
gzipping man pages under /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/lib  /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3/bin
patching script interpreter paths in /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3
checking for references to /build in /nix/store/lazlpbkcg0nyl2kff6yqnr4d18q4s30l-freerdp-2.0.0-rc3...
```
