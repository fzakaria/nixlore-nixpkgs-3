From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 5.2.1 -> 6.0.0
Date: Sun, 18 Mar 2018 21:20:55 +0000
Message-ID: <37345.c374048671@nixpkgs.nixlore.dev>
In-Reply-To: <37345@nixpkgs.nixlore.dev>
References: <37345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37345#issuecomment-374048671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37345&attempt_id=3793f532-87d1-43e7-bae4-92ab3e037de4)

Attempted: varnish

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vfirrgm9f2gp8ql64l26z9d1xbrshh1-varnish-6.0.0-dev/lib
patching script interpreter paths in /nix/store/6vfirrgm9f2gp8ql64l26z9d1xbrshh1-varnish-6.0.0-dev
checking for references to /build in /nix/store/6vfirrgm9f2gp8ql64l26z9d1xbrshh1-varnish-6.0.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/h1ijvpa2nkzwh1njpqn8r3pamnnb16f7-varnish-6.0.0-man
gzipping man pages under /nix/store/h1ijvpa2nkzwh1njpqn8r3pamnnb16f7-varnish-6.0.0-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/h1ijvpa2nkzwh1njpqn8r3pamnnb16f7-varnish-6.0.0-man
checking for references to /build in /nix/store/h1ijvpa2nkzwh1njpqn8r3pamnnb16f7-varnish-6.0.0-man...
/nix/store/kkmmk53lkzd7w1ql6qnjwkzyylvi5l7v-varnish-6.0.0
```
