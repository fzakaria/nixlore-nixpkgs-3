From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haproxy 1.8.9
Date: Mon, 04 Jun 2018 20:44:54 +0000
Message-ID: <41466.c394493164@nixpkgs.nixlore.dev>
In-Reply-To: <41466@nixpkgs.nixlore.dev>
References: <41466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41466#issuecomment-394493164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41466&attempt_id=a5ac63e2-9410-4555-8a2b-105bc267b4ca)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/doc to /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9
shrinking /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/sbin/haproxy
gzipping man pages under /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/sbin
patching script interpreter paths in /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9
checking for references to /build in /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9...
moving /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/sbin/* to /nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9/bin
/nix/store/04vnsms7jsxnqa2026whq5azx7wqcb5q-haproxy-1.8.9
```
