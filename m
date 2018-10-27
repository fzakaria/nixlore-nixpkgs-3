From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopus: 1.2.1 -> 1.3
Date: Sat, 27 Oct 2018 04:16:50 +0000
Message-ID: <49208.c433589188@nixpkgs.nixlore.dev>
In-Reply-To: <49208@nixpkgs.nixlore.dev>
References: <49208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49208#issuecomment-433589188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49208&attempt_id=d415304d-a7ac-4ea5-a7a9-0902a4df3739)

Attempted: libopus

Partial log (click to expand)
```
cannot build derivation '/nix/store/z23p6rfcfcvisvqmcncbwxn3gfzvjzc8-mirrors-list.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bz79jzn6f3f4dgi8q7hklwpmjy19mwh8-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l08jjzb9a20ipvkh5zhg2kvvkacygc64-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bf7512yl89ql16hwssjn12frm7vi6ij9-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qncj7560h36bpsjdii558ngvmsg1nyi8-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a7a1c2sqn8vvzq9qm80cxx4w9nr28z70-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/a8fbq7p98cwpqx0wqridxfysavvd0qr2-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qjb91sad3qks2x7nnsmnsqlrmggxrh24-opus-1.3.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wfcgzdwss3z2ppq1nxhhwck6a0ig99ln-libopus-1.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/wfcgzdwss3z2ppq1nxhhwck6a0ig99ln-libopus-1.3.drv' failed
```
