From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Fri, 09 Feb 2018 11:15:22 +0000
Message-ID: <34562.c364406580@nixpkgs.nixlore.dev>
In-Reply-To: <34562@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#issuecomment-364406580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34562&attempt_id=47eaa71e-f218-4515-b9e1-697c8dbe8ea8)

Partial log (click to expand)
```
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fz5chxdw0bwpbqlzp7liwhh3zx1vkxm7-vm-test-run-rspamd-bindports
/nix/store/6n40vxv5jxg8ppmwi6mgspxyl7w0ljii-vm-test-run-rspamd-deprecated
/nix/store/hfxlhva4hrh2vh75f71hsf8ygqk0dk4b-vm-test-run-rspamd-ipv4only
/nix/store/7zks4mmam1f6p65m9n5jz39wbabnw5pf-vm-test-run-rspamd-ipv4only-socketActivated
/nix/store/n5cpyx9zy07x8rx7plr7s18m7dlmj5b1-vm-test-run-rspamd-simple
/nix/store/abxjhj5zszrk3amfsgmxz738y879c00n-vm-test-run-rspamd-simple-socketActivated
/nix/store/2q6ckm8c512np2051fqz6fmpgs5gd156-vm-test-run-rspamd-socketActivated
```
