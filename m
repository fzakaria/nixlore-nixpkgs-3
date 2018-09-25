From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc*: fix libgomp (OpenMP) to work w/musl, don't build DSO using initial-exec
Date: Tue, 25 Sep 2018 05:35:23 +0000
Message-ID: <47309.c424212975@nixpkgs.nixlore.dev>
In-Reply-To: <47309@nixpkgs.nixlore.dev>
References: <47309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47309#issuecomment-424212975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47309&attempt_id=bfe4b026-5b1a-49e6-82b7-6fee2e92792d)

Attempted: gcc, gcc7, openblas

Partial log (click to expand)
```
copying path '/nix/store/649jspwx2vbv7zl2gf7w654hr0lfmn2z-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/g3czn3wlv3xgs8icrm1mb0g9j7c1iarc-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/r9m5bbm22j1hccw8yz5hfh7m5s9nnmfi-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wcqyrcgk7ws3q2a6pj7zn4m6x1l5fyvp-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8s60cvic2p87szj16bmz7mz1b5wdagi7-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/667hvf0gvh6lidqvmml1ixz1svlq0i8f-openblas-0.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9ha4n70sl6112j4wfpbimdi9xwncglwh-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/083ahg0c6xfksdwz9ga292gjczb0sj77-gcc-wrapper-7.3.0
/nix/store/9ha4n70sl6112j4wfpbimdi9xwncglwh-gcc-wrapper-7.3.0
/nix/store/667hvf0gvh6lidqvmml1ixz1svlq0i8f-openblas-0.3.1
```
