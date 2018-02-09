From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] virtualbox update for linux 4.15
Date: Fri, 09 Feb 2018 10:13:27 +0000
Message-ID: <34758.c364392393@nixpkgs.nixlore.dev>
In-Reply-To: <34758@nixpkgs.nixlore.dev>
References: <34758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34758#issuecomment-364392393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34758&attempt_id=d07dc6d3-5966-4ada-9981-4616b1934d2e)

Partial log (click to expand)
```
cleaning up
killing machine (pid 140)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-virtualbox-net-hostonlyif.drv-0/vde1.ctl': Directory not empty
/nix/store/v6p2byspi325a077cq5nzf1armladq1a-vm-test-run-virtualbox-headless
/nix/store/cx423imbr9vdw9i9fn5scdm03bqcgz7w-vm-test-run-virtualbox-host-usb-permissions
/nix/store/7y4v2zvls7hrmb1sk1j9xa0d0lkncnrq-vm-test-run-virtualbox-net-hostonlyif
/nix/store/rfrp4ygmqplfzgl8r548k20qq3cnmayb-vm-test-run-virtualbox-simple-cli
/nix/store/c9d5clnda20x4jgqlb5i1f9fgaf231b1-vm-test-run-virtualbox-simple-gui
/nix/store/xwjnbzbwv0igi4y677jfkyqkidh7shyf-vm-test-run-virtualbox-systemd-detect-virt
```
