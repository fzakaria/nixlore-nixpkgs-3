From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoptodesk: init at 1.46.99
Date: Sat, 28 Feb 2026 19:41:17 +0000
Message-ID: <495142.c3977643348@nixpkgs.nixlore.dev>
In-Reply-To: <495142@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142#issuecomment-3977643348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260228194117.3nB2yki4ulhKqgxIvyWQM2Q4b_DCHVUNzpmGKC_mF-U@z>

add linux-pam to buildInputs
```
       >     libgobject-2.0.so.0 -> found: /nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib
       >     libglib-2.0.so.0 -> found: /nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib
       >     libuuid.so.1 -> found: /nix/store/q8d0h2kvc0h3w6d5wrvipfp2kji7ph3c-util-linux-minimal-2.41.3-lib/lib
       > setting RPATH to: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib:/nix/store/q43d6pbb9qxyhj6hq4id5mdg6gfrz6gv-gtk+3-3.24.51/lib:/nix/store/v42v9jm1a5v7i9b0wzgmm83jwpp1r4mn-pango-1.57.0/lib:/nix/store/zjarzxjwirqym8wasmzgvqjvvp3bbwr9-cairo-1.18.4/lib:/nix/store/f8f11x06gi8ycykwb2yyhv5jgjj5b8fv-gdk-pixbuf-2.44.5/lib:/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib:/nix/store/q8d0h2kvc0h3w6d5wrvipfp2kji7ph3c-util-linux-minimal-2.41.3-lib/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libpam.so.0 wanted by /nix/store/hn2zjcwhfl2qk9r16nibzz14wba19gg6-hoptodesk-1.45.9/bin/hoptodesk
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/bsfl99f1v5qw0g3ggia990cyajb3db1y-hoptodesk-1.45.9.drv
```
