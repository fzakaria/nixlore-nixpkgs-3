From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Sun, 29 Apr 2018 23:39:33 +0000
Message-ID: <37814.c385290745@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-385290745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=f0332f9b-2811-42fd-9e41-86047c6b031d)

Attempted: systemd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s0w3rr3grfq78svmp8kn2r0jnmmxw0i6-libidn2-2.0.4-info
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s0w3rr3grfq78svmp8kn2r0jnmmxw0i6-libidn2-2.0.4-info
checking for references to /build in /nix/store/s0w3rr3grfq78svmp8kn2r0jnmmxw0i6-libidn2-2.0.4-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/am7rh9ci8cbyk6v8pb9hxrqq2wrbambc-libidn2-2.0.4-devdoc
gzipping man pages under /nix/store/am7rh9ci8cbyk6v8pb9hxrqq2wrbambc-libidn2-2.0.4-devdoc/share/man/
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/am7rh9ci8cbyk6v8pb9hxrqq2wrbambc-libidn2-2.0.4-devdoc
checking for references to /build in /nix/store/am7rh9ci8cbyk6v8pb9hxrqq2wrbambc-libidn2-2.0.4-devdoc...
/nix/store/04hr2vymd6wr0wpp9mbi1d0cw62i1nw5-systemd-238
```
