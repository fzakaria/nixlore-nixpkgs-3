From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the lldpd service not starting on NixOS 18.09
Date: Tue, 11 Sep 2018 18:42:12 +0000
Message-ID: <46367.c420378399@nixpkgs.nixlore.dev>
In-Reply-To: <46367@nixpkgs.nixlore.dev>
References: <46367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46367#issuecomment-420378399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46367&attempt_id=50482b33-03e4-4ab7-b617-e3bcdd532e97)

Attempted: lldpd

Partial log (click to expand)
```
checking for references to /build in /nix/store/xkvd86ywx00g1f0gravxj2mph21zyvdh-lldpd-1.0.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/nl8x71cpipbwcinzws1q2z0qhi91qvni-lldpd-1.0.1-man
gzipping man pages under /nix/store/nl8x71cpipbwcinzws1q2z0qhi91qvni-lldpd-1.0.1-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nl8x71cpipbwcinzws1q2z0qhi91qvni-lldpd-1.0.1-man
checking for references to /build in /nix/store/nl8x71cpipbwcinzws1q2z0qhi91qvni-lldpd-1.0.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hnl7yqry4w9ikxicq70qx1nf6plvn9g4-lldpd-1.0.1-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hnl7yqry4w9ikxicq70qx1nf6plvn9g4-lldpd-1.0.1-doc
checking for references to /build in /nix/store/hnl7yqry4w9ikxicq70qx1nf6plvn9g4-lldpd-1.0.1-doc...
```
