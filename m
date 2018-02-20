From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Tue, 20 Feb 2018 11:30:00 +0000
Message-ID: <35194.c366949209@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-366949209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=aa37d9e9-3343-409f-80b1-9ad3979a28e8)

Partial log (click to expand)
```
cannot build derivation '/nix/store/vxvj43k634kj9kzh96hb8xv53lgfl21p-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4z103vvpjhlx4g6l5ym0csn0dmafd4qi-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zgw861spmi6g4w77zrszsh73lbm3gwm9-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yk826rynak2ipmc8472659bdn164ihli-nixos-system-one--18.03.git.b0dcf3f.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ax2sjncx37qdd53b1d66qwqnzhbi631n-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nhzxl1wyr7r5cywgjz5b0kck48rnx9vm-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h9r531sgyxvhjl7hnhqay6jiw3kk99r5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5a1aazp6j0wrki2hili1jvr10jdbk0hv-nixos-test-driver-rabbitmq.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pi557gs0v9gganifdkrkn2lzzpnf3yy3-vm-test-run-rabbitmq.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pi557gs0v9gganifdkrkn2lzzpnf3yy3-vm-test-run-rabbitmq.drv' failed
```
