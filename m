From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libSM: 1.2.2 -> 1.2.3
Date: Sun, 21 Oct 2018 20:55:38 +0000
Message-ID: <48174.c431703174@nixpkgs.nixlore.dev>
In-Reply-To: <48174@nixpkgs.nixlore.dev>
References: <48174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48174#issuecomment-431703174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48174&attempt_id=4a5cad3d-df95-4a9e-a488-74433839032c)

Attempted: xorg.libSM

Partial log (click to expand)
```
cannot build derivation '/nix/store/bf7512yl89ql16hwssjn12frm7vi6ij9-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/05xanv6g6884nwar2r38d2mzf2f8377i-xproto-7.0.31.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kx9gjmq89fxzfgh6kc90ml4pxvsr2b6x-xtrans-1.3.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zmgfh4qjzbv68zjlndfdfclkkqbh3xjz-libICE-1.0.9.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qncj7560h36bpsjdii558ngvmsg1nyi8-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a7a1c2sqn8vvzq9qm80cxx4w9nr28z70-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/a8fbq7p98cwpqx0wqridxfysavvd0qr2-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/p4h62k4px5nh4ikq5pa268zs947ifbhb-libSM-1.2.3.tar.bz2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gqam16yb3h97w7ii9dnmxv9isdmsw0ad-libSM-1.2.3.drv': 7 dependencies couldn't be built
error: build of '/nix/store/gqam16yb3h97w7ii9dnmxv9isdmsw0ad-libSM-1.2.3.drv' failed
```
