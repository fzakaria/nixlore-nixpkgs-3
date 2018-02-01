From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 03:07:16 +0000
Message-ID: <34482.c362144496@nixpkgs.nixlore.dev>
In-Reply-To: <34482@nixpkgs.nixlore.dev>
References: <34482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34482#issuecomment-362144496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34482&attempt_id=f1cdcb12-4e83-4bcc-96fe-cb166eac99e8)

Partial log (click to expand)
```
building path(s) ‘/nix/store/54rqcdf3bp6q5q7pxi1zrpzip2dizspj-unit-systemd-vconsole-setup.service’
cannot build derivation ‘/nix/store/1arrhm09rkwlrfix4bwmj0w1jjvv7m94-system-units.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/qzdrmynrjpkysgf996lvpwqm1map0pv0-etc.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/ihzlshqiz8jambiqbqdqzxvgdg672n7s-nixos-system-machine-17.09.git.f40bb58.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/gk81qrw2igq8ym0821akw01pix0kz31w-reginfo.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nplkidkxx9r7zpxfxgq8f1957i3dfc8v-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/7hqf8qkj3pyvapg7vifr2dd73jra1rbf-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/83km4dlcbjzlj2x500ry4isiv7l3if9j-nixos-test-driver-dovecot.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ywvfv6rq1rb4rl4ac6rlrwbvfanzyrn0-vm-test-run-dovecot.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ywvfv6rq1rb4rl4ac6rlrwbvfanzyrn0-vm-test-run-dovecot.drv’ failed
```
