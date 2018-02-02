From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.0 -> 1.1
Date: Fri, 02 Feb 2018 04:27:33 +0000
Message-ID: <34504.c362483030@nixpkgs.nixlore.dev>
In-Reply-To: <34504@nixpkgs.nixlore.dev>
References: <34504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34504#issuecomment-362483030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34504&attempt_id=2df08454-4828-4f65-ad7e-7a1a227b2c4a)

Partial log (click to expand)
```
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/bin/run-on-bat: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/bin/tlp: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/bin/tlp-stat: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/bin/.tlp-pcilist-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/93865mz7pp3r3vjwqwlpr9wjknybj946-perl-5.24.3/bin/perl"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/lib/udev/tlp-usb-udev: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/share/tlp-pm/tlp-rf-func: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/share/tlp-pm/tlp-functions: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1/share/tlp-pm/tpacpi-bat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/93865mz7pp3r3vjwqwlpr9wjknybj946-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-tlp-1.1.drv-0 in /nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1...
/nix/store/n7af3jhvd8m1gphf7crmkpdicjcz2hx9-tlp-1.1
```
