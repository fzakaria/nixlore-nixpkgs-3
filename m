From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.1 -> 1.10.2
Date: Thu, 03 May 2018 14:33:42 +0000
Message-ID: <39894.c386316602@nixpkgs.nixlore.dev>
In-Reply-To: <39894@nixpkgs.nixlore.dev>
References: <39894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39894#issuecomment-386316602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39894&attempt_id=d77ebf5b-3c1d-4586-80ed-ef89b6f3161e)

Attempted: docker

Partial log (click to expand)
```
wrapping `/nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/bin/.hg-wrapped'...
cannot build derivation '/nix/store/chqi6shhy7maqyhdlmwvnphd1n6jjh8d-go-1.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/96xqfr8sprj3iaxl226kjxinc6np33f2-go-1.9.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jy7w02zqbijimz04zfb2kkrv3zf6x6qy-docker-containerd.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mswghhhjp83ckkqi2p0g09q3p3wpdnk3-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i73fmcqs62k8lcz07zhxzsks3v9yya3r-docker-proxy-7b2b1feb1de4817d522cc372af149ff48d25028e.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/99xl12d62f36n66d2r1kka73208zp6yd-go-md2man-1.0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nqa3a5i61ksabjzn8s74rsrfngg0rs06-docker-runc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vym7iz2nl4i41byj0xlzhfvxzad77i03-docker-18.03.1-ce.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vym7iz2nl4i41byj0xlzhfvxzad77i03-docker-18.03.1-ce.drv' failed
```
