From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.34 -> 1.0.35, 1.1pre16 -> 1.1pre17 (security update)
Date: Mon, 08 Oct 2018 15:07:48 +0000
Message-ID: <48050.c427871258@nixpkgs.nixlore.dev>
In-Reply-To: <48050@nixpkgs.nixlore.dev>
References: <48050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48050#issuecomment-427871258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48050&attempt_id=40339893-00b3-4d47-86f6-fe605a62dea2)

Attempted: tinc, tinc_pre

Partial log (click to expand)
```
gzipping man pages under /nix/store/snyjhdr1w8ydgjm0yg0ndqsvv0f38qxr-tinc-1.1pre17-man/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/snyjhdr1w8ydgjm0yg0ndqsvv0f38qxr-tinc-1.1pre17-man
checking for references to /build in /nix/store/snyjhdr1w8ydgjm0yg0ndqsvv0f38qxr-tinc-1.1pre17-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/rsrlmd5ry0dzz4wbz1bpd9pswhah5f6x-tinc-1.1pre17-info
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rsrlmd5ry0dzz4wbz1bpd9pswhah5f6x-tinc-1.1pre17-info
checking for references to /build in /nix/store/rsrlmd5ry0dzz4wbz1bpd9pswhah5f6x-tinc-1.1pre17-info...
/nix/store/m1x0qfazpddd21g3qdvgsbc60ass8bhr-tinc-1.0.35
/nix/store/6dd787lzl32n9vp6pkam8hb7pnl6h0fp-tinc-1.1pre17
```
