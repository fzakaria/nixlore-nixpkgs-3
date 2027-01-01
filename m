From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ioquake3: 0-unstable-2026-11-04 -> 0-unstable-2026-12-26
Date: Fri, 01 Jan 2027 20:12:40 +0000
Message-ID: <609784.c8289926413@nixpkgs.nixlore.dev>
In-Reply-To: <609784@nixpkgs.nixlore.dev>
References: <609784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609784#issuecomment-8289926413
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609784 --package nixosTests.quake3`
Commit: `c525fada8d483cc9b5e598d91d89b540628f391e`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.quake3

---

nixosTests.quake3
<pre>[8.62s] kill QemuMachine (pid 51)
client2 # qemu-system-x86_64: terminating on signal 15 from pid 51 (/nix/store/xngm35bb0jh3iwijj4smzpyp6aglrq3c-python3-3.14.11/bin/python3.14)
client2 # [2027-01-01T20:10:52Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2027-01-01T20:10:52Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2027-01-01T20:10:52Z INFO  virtiofsd] Client disconnected, shutting down
server # [    6.486168] network-addresses-eth1-start[628]: adding address 2001:db8:1::3/64... done
server # [    6.500294] systemd[1]: Finished Address configuration of eth1.
server # [    6.519213] dhcpcd[637]: dhcpcd-10.5.3 starting
server # [    6.521319] dhcpcd[689]: dev: loaded udev
server # [    6.600279] 8021q: 802.1Q VLAN Support v1.8
server # [    6.600479] 8021q: adding VLAN 0 to HW filter on device eth1
server # [    6.530354] systemd[1]: Finished Extra networking commands..
server # [    6.531655] systemd[1]: Reached target Network.
server # [    6.533632] systemd[1]: Starting Permit User Sessions...
[8.69s] kill QemuMachine (pid 52)
server # qemu-system-x86_64: terminating on signal 15 from pid 52 (/nix/store/xngm35bb0jh3iwijj4smzpyp6aglrq3c-python3-3.14.11/bin/python3.14)
server # [2027-01-01T20:10:52Z INFO  virtiofsd] Client disconnected, shutting down
server # [2027-01-01T20:10:52Z INFO  virtiofsd] Client disconnected, shutting down
server # [2027-01-01T20:10:52Z INFO  virtiofsd] Client disconnected, shutting down
[8.82s] (finished: cleanup, in 0.31 seconds)</pre>
