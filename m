From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless}-experimental: 17.79 -> 18.26
Date: Tue, 07 Apr 2020 16:56:13 +0000
Message-ID: <84523.c610503086@nixpkgs.nixlore.dev>
In-Reply-To: <84523@nixpkgs.nixlore.dev>
References: <84523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84523#issuecomment-610503086
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm doing something wrong, but I get hash mismatches when I run `nixpkgs-review` on this PR:

```
hash mismatch in fixed-output derivation '/nix/store/r706vdw3k4vf3mxax3ir5nfgh2ahrpda-factorio_alpha_x64-0.17.79.tar.xz':
  wanted: sha256:1fg2wnia6anzya4m53jf2xqwwspvwskz3awdb3j0v3fzijps94wc
  got:    sha256:1py1h4gpdhmpvz3x1f6wnycjm8cwnlgflhahhjwbm5rkz633xmh6
cannot build derivation '/nix/store/rmvhnfl1wqgkyfdcz0q9d01nv0bpvzpk-factorio-alpha-0.17.79.drv': 1 dependencies couldn't be built
hash mismatch in fixed-output derivation '/nix/store/0klg527zbgxjyqs0rn5bbh74rxjvb7qn-factorio_alpha_x64-0.18.17.tar.xz':
  wanted: sha256:0ga6lynzmdzj09d69in4fwl4wmy7br137jsiw2a6f9r4kj0v7d5i
  got:    sha256:1532a046nkr70q7dzqx7276i8snmpcjnrqjj2ik6aa3im01wkvlr
```

Is it because I haven't supplied a `username`/`token` or something?
