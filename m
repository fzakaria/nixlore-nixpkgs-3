From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 22:40:24 +0000
Message-ID: <46362.c420450279@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420450279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=f4fe5c3f-bc7d-4436-85ac-73ab6cc20f45)

Attempted: fd

Partial log (click to expand)
```
cannot build derivation '/nix/store/ajp1dq347yjpiw53i59cizdd0dw43q90-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mmspxib9ar4d1mld1zn29hiwlswy6l56-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/m14n58jg1mcqg3ywiwz98dgdvi2y7acj-git-2.18.0.drv': 29 dependencies couldn't be built
cannot build derivation '/nix/store/dv0znvjk4syz4255jw06k73sfzbjv9i5-libgit2-0.26.6.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/q6srb8vb4bdvi0swwxk73dhi8zs2vwpf-rustc-bootstrap-1.26.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/l9v5l4fmvzw1d74hax8ysn64cv0cv8ii-cargo-bootstrap-1.26.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/mi6z331lvzd2iqy8vw88161l3a911r2i-rustc-1.27.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/g88y3qgqnd0igmmynyj03k4jlbgw8qv1-cargo-1.27.0.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/0c5c9wn2809krxcdcjkmaq0rpd9xswlr-fd-7.1.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/0c5c9wn2809krxcdcjkmaq0rpd9xswlr-fd-7.1.0.drv' failed
```
