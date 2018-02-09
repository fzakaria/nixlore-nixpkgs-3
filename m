From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Fri, 09 Feb 2018 11:03:52 +0000
Message-ID: <34562.c364404153@nixpkgs.nixlore.dev>
In-Reply-To: <34562@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#issuecomment-364404153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34562&attempt_id=67b4ebd0-4e53-4d11-9195-c32feed3a729)

Partial log (click to expand)
```
machine# [   26.373297] rspamd[765]: <4pr1kh>; map; read_map_file: /nix/store/dddvgkwkx31ic2q3wdfx18xsfnqpvy0b-rspamd-1.6.5/etc/rspamd/2tld.inc: read map dat, 8213 bytes
/nix/store/dccvpliw89gfhr5v5qypafz7039p46b5-vm-test-run-rspamd-socketActivated
machine# [   26.375293] rspamd[765]: <4pr1kh>; map; rspamd_map_file_read_callback: rereading map file /var/lib/rspamd/2tld.inc.local
machine: exit status 0
machine# [   26.379489] rspamd[765]: <4pr1kh>; map; read_map_file: /var/lib/rspamd/2tld.inc.local: map file is unavailable for reading
test script finished in 28.00s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-rspamd-ipv4only-socketActivated.drv-0/vde1.ctl': Directory not empty
```
