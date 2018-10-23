From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Tue, 23 Oct 2018 15:57:09 +0000
Message-ID: <47684.c432307950@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-432307950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47684&attempt_id=72c73efb-13b9-42ec-a4b6-75f98a64e8d6)

Attempted: tests.nixos-functions.nixosTest-test, tests.nixos-functions.nixos-test

Partial log (click to expand)
```
building '/nix/store/2qq81mmf4kc75d2vz1vjza0w2cln5jsg-unit-polkit.service.drv'...
building '/nix/store/7vrv7477qqwpbgnw2ka19y47hf5nz6w4-unit-systemd-fsck-.service.drv'...
building '/nix/store/5ny207c93rri58nds5a85g1hydiqz2w8-unit-dbus.service.drv'...
building '/nix/store/r3ywvinmx5x2vfh3s38mjg87hq4b68n9-unit-dbus.service.drv'...
building '/nix/store/daiily46ya44kk4q5h5dgs2y1vry9p97-system-units.drv'...
building '/nix/store/zaflv7ffp4sj4p7jznb77rnr0cp663vy-user-units.drv'...
building '/nix/store/zmnn9a8gpwq1yi73f32fxy3nwnylpvdj-etc.drv'...
building '/nix/store/vmbf1zkrqza5ikpvwb12l207q4mifcz6-nixos-system-nixos-19.03.git.bba4655.drv'...
/nix/store/1l8lgk0ix55yqczawszyaaiiwpwkg6f0-vm-test-run-nixosTest-test
/nix/store/qgfi5vyy2dncq5cvyk98xgxmj7x5zqk4-nixos-system-nixos-19.03.git.bba4655
```
