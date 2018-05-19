From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 21:48:41 +0000
Message-ID: <40744.c390434912@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390434912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=ad0f3f07-811c-4811-b593-21ffde9e4fb4)

Attempted: wireguard-tools

The following builds were skipped because they don't evaluate on x86_64-darwin: linuxPackages_testing_bcachefs.wireguard, linuxPackages_4_16.wireguard, linuxPackages_4_14.wireguard, linuxPackages.wireguard, linuxPackages_hardened.wireguard, linuxPackages_4_9.wireguard, linuxPackages_copperhead_stable.wireguard, linuxPackages_latest_hardened.wireguard, linuxPackages_4_4.wireguard, linuxPackages_copperhead_lts.wireguard, linuxPackages_samus_4_12.wireguard, linuxPackages_samus_latest.wireguard, linuxPackages_xen_dom0_hardened.wireguard, linuxPackages_latest_xen_dom0.wireguard, linuxPackages_xen_dom0.wireguard, linuxPackages_latest.wireguard, linuxPackages_latest_xen_dom0_hardened.wireguard

Partial log (click to expand)
```
'man/wg-quick.8' -> '/nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514//share/man/man8/wg-quick.8'
'completion/wg-quick.bash-completion' -> '/nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514//share/bash-completion/completions/wg-quick'
make: Leaving directory '/private/tmp/nix-build-wireguard-tools-0.0.20180514.drv-0/source/src/tools'
post-installation fixup
gzipping man pages under /nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514/bin
patching script interpreter paths in /nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514
/nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514/bin/wg-quick: interpreter directive changed from "/usr/local/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/nabmxajmdcpnrfnrpgby7lj8m9yrbrag-wireguard-tools-0.0.20180514
```
