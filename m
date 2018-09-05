From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinc: fix darwin build
Date: Wed, 05 Sep 2018 13:02:18 +0000
Message-ID: <46092.c418722049@nixpkgs.nixlore.dev>
In-Reply-To: <46092@nixpkgs.nixlore.dev>
References: <46092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46092#issuecomment-418722049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46092&attempt_id=522b10ad-6d14-431f-a960-8d7be6c06420)

Attempted: python36Packages.thinc, python27Packages.thinc

Partial log (click to expand)
```
copying path '/nix/store/wiviadg6f35l14r8ggp9a3v5zg67180g-python3.6-toolz-0.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vy17vfn8v8z0jj2yq0ajdbwlvygsb115-python3.6-tqdm-4.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v4ac3a0plwivhzly1p1sfzcm0nhqr0cc-python3.6-wrapt-1.10.11' from 'https://cache.nixos.org'...
copying path '/nix/store/ahdhxr700nl8xy0cmac2cp23m92hk8lg-python3.6-mock-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g256w45wk6fx2fg03x700s38gj3pa9q0-python3.6-more-itertools-4.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k82faygdwff4a8nd0xa0j5xa30fn6dmm-python3.6-pytest-3.7.4' from 'https://cache.nixos.org'...
copying path '/nix/store/bkp9yldkb2gx4877g92nlmgp9gsh0qmq-python3.6-cytoolz-0.9.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k7qd5m9bd9ich64pjqa55vsvbhdnl00w-python3.6-thinc-6.11.2' from 'https://cache.nixos.org'...
/nix/store/k7qd5m9bd9ich64pjqa55vsvbhdnl00w-python3.6-thinc-6.11.2
/nix/store/n39kky1h2b4a21psxbv4323ndddiyh06-python2.7-thinc-6.11.2
```
