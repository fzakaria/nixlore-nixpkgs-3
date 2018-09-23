From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.11.0 -> 1.11.1
Date: Sun, 23 Sep 2018 11:59:14 +0000
Message-ID: <47211.c423811319@nixpkgs.nixlore.dev>
In-Reply-To: <47211@nixpkgs.nixlore.dev>
References: <47211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47211#issuecomment-423811319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47211&attempt_id=a20de5ed-2696-4d9d-a357-7b883667b255)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
copying path '/nix/store/3zn4r2j0hibm4p7gqn8kdjzjncmzj7pf-python3.6-cfgv-1.1.0' from 'https://cache.nixos.org'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
copying path '/nix/store/va3svnh42vl5aggkr8g13kjac139fnim-python3.6-aspy.yaml-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jcgrs4dpi314bxc9xchlcdkvssa3q9nj-python3.6-virtualenv-16.0.0' from 'https://cache.nixos.org'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/mkn35jd7dz2499ad84m6zvm8v96424g6-pre_commit-1.11.1.tar.gz.drv' failed with exit code 254
cannot build derivation '/nix/store/x6q84d723zsb1i43ic9p73vvfrcsmjx7-pre_commit-1.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x6q84d723zsb1i43ic9p73vvfrcsmjx7-pre_commit-1.11.1.drv' failed
```
