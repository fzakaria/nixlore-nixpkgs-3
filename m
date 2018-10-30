From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 17:29:32 +0000
Message-ID: <49158.c434396261@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434396261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=05c67d4d-270c-4ab5-8f3f-600462bd9ced)

Attempted: doh-proxy

Partial log (click to expand)
```
building '/nix/store/ij8538k4n3frfa0673m09gv3hipkj9wd-188772abcea038c31dae7d607e487eeed44391bc.patch.drv'...

trying https://github.com/aio-libs/aiohttp-remotes/commit/188772abcea038c31dae7d607e487eeed44391bc.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1879    0  1879    0     0   4944      0 --:--:-- --:--:-- --:--:--  4931
fixed-output derivation produced path '/nix/store/s1cifhjg71p7w7mzwdag34mcaggdbpn9-188772abcea038c31dae7d607e487eeed44391bc.patch' with sha256 hash '0pb1y4jb8ar1szhnjiyj2sdmdk6z9h6c3wrxw59nv9kr3if5igvs' instead of the expected hash '12g6nyjl4nm1x80fv3mg8b0c9lg4rb1fw53yabc2rvz9m621hckn'
cannot build derivation '/nix/store/l1mzhar82zqqkl27jw3y0bhvxqg8qsd6-python3.6-aiohttp_remotes-0.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ply9q38rp2sm69hmzly7xjlikbw8vyh3-doh-proxy-0.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ply9q38rp2sm69hmzly7xjlikbw8vyh3-doh-proxy-0.0.8.drv' failed
```
