From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd : use correct path for read/write configuration
Date: Fri, 16 Nov 2018 23:51:25 +0000
Message-ID: <50478.c439563230@nixpkgs.nixlore.dev>
In-Reply-To: <50478@nixpkgs.nixlore.dev>
References: <50478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50478#issuecomment-439563230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50478&attempt_id=71f2bb0c-d3de-4480-a47c-a675ea8a355e)

Attempted: fprintd

Partial log (click to expand)
```
shrinking /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/bin/fprintd-verify
shrinking /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/bin/fprintd-list
shrinking /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/bin/fprintd-delete
shrinking /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/bin/fprintd-enroll
shrinking /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/lib/security/pam_fprintd.so
gzipping man pages under /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/lib  /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/libexec  /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0/bin
patching script interpreter paths in /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0
checking for references to /build in /nix/store/m97h19n7yn9h025di8xn1sjm7dqx0i6c-fprintd-0.8.0...
```
