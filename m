From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 19 Feb 2018 21:19:03 +0000
Message-ID: <35194.c366805068@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-366805068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=f7d8b88b-3bd0-49f6-81df-b405707b68be)

Partial log (click to expand)
```
cannot build derivation '/nix/store/xwnjpqdwxwzky0w9i840lp5sd4zffpn3-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dzlwvkzq9kv11k79zwkfawxwn5q7w50i-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gqq41jqi7wmy2sl1zh2n85kv33dyylbl-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/043ghpsyp22qdl4l9ml2n2nfs05zbgqg-nixos-system-one--18.03.git.d9ffcee.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7721m7vw5cwqj49bjw91gi7w55qkzkjk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gw4bps6f74dpqsrqb453hchrhqjpdvhl-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ax6hji0gki0w7sbcq6s26836szx61f78-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ha0f5qrw5p2grh4f81smpwvjgnnfycnw-nixos-test-driver-rabbitmq.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ck1nkchascpmcbn6ch1yjilz452b7wn2-vm-test-run-rabbitmq.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ck1nkchascpmcbn6ch1yjilz452b7wn2-vm-test-run-rabbitmq.drv' failed
```
