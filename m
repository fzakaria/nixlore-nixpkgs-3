From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Mon, 26 Feb 2018 06:37:57 +0000
Message-ID: <33620.c368404538@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368404538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=0ff087bb-253d-4222-9be2-d85ea9d319b3)

Partial log (click to expand)
```
cannot build derivation '/nix/store/jacsi2axgkpb2q9jhl7xz6li7kkyxr5c-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6l7cq7fbpybp8h2mnqwnba4r6nbzk98j-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7dv4qr31wdwz5n1libl0ad235gbgvg51-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qza9fikvn1r2hpgvi759p0s0z5ygg7l1-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bc0sq7bnbchyxwjrgav7k97cx093f8mq-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p3a2kx74562s0l0xc6j4g7xcj7p6xmvy-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r3z3qnk5imxzk925nnhpjh42zw7vqi4q-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zks0kd4v509pi6d78hvq8ybcai6a3b67-nixos-test-driver-ipv6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/azjm18y81qv3d3z20wig9ghi30by9ycn-vm-test-run-ipv6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/azjm18y81qv3d3z20wig9ghi30by9ycn-vm-test-run-ipv6.drv' failed
```
