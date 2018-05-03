From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.1 -> 1.10.2
Date: Thu, 03 May 2018 10:40:56 +0000
Message-ID: <39894.c386254870@nixpkgs.nixlore.dev>
In-Reply-To: <39894@nixpkgs.nixlore.dev>
References: <39894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39894#issuecomment-386254870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39894&attempt_id=391ab447-33a5-413d-b196-4f7e01fc1517)

Attempted: docker

Partial log (click to expand)
```
wrapping `/nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/bin/.hg-wrapped'...
cannot build derivation '/nix/store/w0lwrynr15nylcmy0dh028w2g8kng5xa-go-1.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x63saks6hsajpj7jz7wh9qj8h7myy5z5-go-1.9.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h8sf1qfxcf1vhg818fnzpqi9cmd600zf-docker-containerd.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nrjjvwk9yibrh18sfkgxaqhvc853n6c9-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gf7aamc0gwmr05dp78p6pw7xfjpygb86-docker-proxy-7b2b1feb1de4817d522cc372af149ff48d25028e.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5j7jkfgn1m4r365d0p9mq3ciwgg5z0qj-go-md2man-1.0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wsjvmq6lhlx98jqmlgfyb3kr3p2djgr8-docker-runc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0hdlz61r9n5qb1ka7c2k35n0bilk4jnd-docker-18.03.1-ce.drv': 5 dependencies couldn't be built
error: build of '/nix/store/0hdlz61r9n5qb1ka7c2k35n0bilk4jnd-docker-18.03.1-ce.drv' failed
```
