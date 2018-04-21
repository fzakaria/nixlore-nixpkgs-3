From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot module: test dovecot's LDA
Date: Sat, 21 Apr 2018 19:54:33 +0000
Message-ID: <38816.c383325443@nixpkgs.nixlore.dev>
In-Reply-To: <38816@nixpkgs.nixlore.dev>
References: <38816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38816#issuecomment-383325443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38816&attempt_id=126530e1-1797-41fd-8b2b-ab31b8c3a9fd)

Attempted: tests.dovecot

Partial log (click to expand)
```
cannot build derivation '/nix/store/hza1ci8svm9nhmhpzrb0v6rrr735wd85-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ngpp35j32fnr3dz38vdgry6kb25ix5vs-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2crv094k5pdkxax7nd577mmgk6ac7g2v-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/l08j36332icmpx5cf657573h2bs40vak-nixos-system-machine-18.09.git.f191e64.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5g4c50vyrfbj2ld57wq97h4ysqvrhsnw-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xigij9xhygcfh83zwsxy6d9y5zy623my-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3s0hbmashza0dhbl2j6sa581h7yfj55v-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qcyfs8hg59fsdv1xr48whv8m4dljrdvi-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ldhnd69a6yvagr5ysak69xmrgliiqq52-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ldhnd69a6yvagr5ysak69xmrgliiqq52-vm-test-run-dovecot.drv' failed
```
