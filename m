From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.79 -> 2.80
Date: Mon, 19 Nov 2018 23:23:52 +0000
Message-ID: <50803.c440078892@nixpkgs.nixlore.dev>
In-Reply-To: <50803@nixpkgs.nixlore.dev>
References: <50803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50803#issuecomment-440078892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50803&attempt_id=accc1634-9dd6-477d-b65d-2ff14fad94c4)

Attempted: dnsmasq

Partial log (click to expand)
```
shrinking /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80/bin/dhcp_release6
shrinking /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80/bin/dhcp_release
shrinking /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80/bin/dhcp_lease_time
shrinking /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80/bin/dnsmasq
gzipping man pages under /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80/bin
patching script interpreter paths in /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80
checking for references to /build/ in /nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80...
/nix/store/a9jsn4an9gbl0jx70wdzasmbqfmfnr9f-dnsmasq-2.80
```
