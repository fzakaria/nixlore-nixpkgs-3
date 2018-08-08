From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180708 -> 0.0.20180802
Date: Wed, 08 Aug 2018 22:50:56 +0000
Message-ID: <44490.c411578521@nixpkgs.nixlore.dev>
In-Reply-To: <44490@nixpkgs.nixlore.dev>
References: <44490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44490#issuecomment-411578521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44490&attempt_id=c0d2b002-6e1b-4b91-9bd4-292486715866)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
building of ‘/nix/store/pds5cdx2smkknjk9qcnrcv0dd8m32av5-linux-4.14.61.drv’ timed out after 1800 seconds
building path(s) ‘/nix/store/ykb9kq2gj2avdqvxpfrdgp563hbv3ni3-source’

trying https://git.zx2c4.com/WireGuard/snapshot/WireGuard-0.0.20180802.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  266k    0  266k    0     0   425k      0 --:--:-- --:--:-- --:--:--  425k
unpacking source archive /tmp/nix-build-source.drv-0/WireGuard-0.0.20180802.tar.xz
cannot build derivation ‘/nix/store/2dr3j5m3cza1v213aq9blz5i8y12wid2-wireguard-0.0.20180802.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2dr3j5m3cza1v213aq9blz5i8y12wid2-wireguard-0.0.20180802.drv’ failed
```
