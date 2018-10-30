From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bison: 3.1 -> 3.2.1
Date: Tue, 30 Oct 2018 13:44:58 +0000
Message-ID: <49454.c434306333@nixpkgs.nixlore.dev>
In-Reply-To: <49454@nixpkgs.nixlore.dev>
References: <49454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49454#issuecomment-434306333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49454&attempt_id=82f1db98-834f-4b28-b3fa-dde018fcefbe)

Attempted: bison

Partial log (click to expand)
```
cannot build derivation '/nix/store/px8cs72y18qxw0g61hq96v6bdgry56p8-mirrors-list.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lyiwgdzwwszlknrkh34izsjlkh0xk919-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/g12gxim5bhm655r9dvsy5f9fglp15fqv-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2aq9zh5cq8kdr04jipirsm8sdsgp42sf-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dr0i854lvpm4z4sd9fhcggrm8i88zfm3-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0jnxfw20fl52ndjjff27zp1xnybi3zsh-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lik7mh5c7p87jndhj5d062zixqs3lr6l-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8pa0pxpvq0qi3qavbapssw1hjy8qd07q-bison-3.2.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a4b25j5ymq3ac2cy9hbjladm4379s7fv-bison-3.2.drv': 5 dependencies couldn't be built
error: build of '/nix/store/a4b25j5ymq3ac2cy9hbjladm4379s7fv-bison-3.2.drv' failed
```
