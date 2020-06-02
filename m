From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Tue, 02 Jun 2020 12:25:59 +0000
Message-ID: <86105.c637508008@nixpkgs.nixlore.dev>
In-Reply-To: <86105@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#issuecomment-637508008
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and another run later:
```
...
chine # [   26.987062] systemd[1]: Finished Permit User Sessions.
machine # [   26.996923] nscd[682]: 682 monitoring directory `/etc` (2)
machine # [   27.015134] systemd[1]: Started Getty on tty1.
machine # [   27.020695] systemd[1]: Reached target Login Prompts.
machine: must succeed: curl --insecure -L http://localhost:15353
machine # [   28.013792] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [   27.772391] dhcpcd[611]: eth0: waiting for carrier
machine # [   27.788737] dhcpcd[611]: eth0: carrier acquired
machine # [   28.063288] dhcpcd[611]: DUID 00:01:00:01:26:69:01:b9:52:54:00:12:34:56
machine # [   28.092478] dhcpcd[611]: eth0: IAID 00:12:34:56curl: (
machine # 7) Fa[   28.114928] iled dhcpcd[611]: to ceth0: adding address fe80::5054:ff:fe12:3456onne
machine # ct to localhost port 15353: Connection refused
machine: output:
error: command `curl --insecure -L http://localhost:15353` failed (exit code 7)
cleaning up
killing machine (pid 9)
(0.00 seconds)
builder for '/nix/store/s7zgvrizdyc3r3kj4llldqj6276h2byn-vm-test-run-librespot.drv' failed with exit code 1
error: build of '/nix/store/s7zgvrizdyc3r3kj4llldqj6276h2byn-vm-test-run-librespot.drv' failed
```
