From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmwareLinuxNonfree: 2018-01-04 -> 2018-03-20
Date: Tue, 27 Mar 2018 19:53:38 +0000
Message-ID: <37930.c376653359@nixpkgs.nixlore.dev>
In-Reply-To: <37930@nixpkgs.nixlore.dev>
References: <37930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37930#issuecomment-376653359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37930&attempt_id=be50c8c5-e51c-4b6f-b35b-388d38e26688)

Attempted: firmwareLinuxNonfree

Partial log (click to expand)
```
build flags: SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash
make: Nothing to be done for 'all'.
installing
install flags: install SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash DESTDIR=\$\(out\)
mkdir -p /nix/store/vbkpdyyryya4z8may50m45fqmh85kfnx-firmware-linux-nonfree-2018-03-20-iwlwifi-fw-2018-03-02/lib/firmware
cp -r * /nix/store/vbkpdyyryya4z8may50m45fqmh85kfnx-firmware-linux-nonfree-2018-03-20-iwlwifi-fw-2018-03-02/lib/firmware
rm -rf /nix/store/vbkpdyyryya4z8may50m45fqmh85kfnx-firmware-linux-nonfree-2018-03-20-iwlwifi-fw-2018-03-02/lib/firmware/usbdux
find /nix/store/vbkpdyyryya4z8may50m45fqmh85kfnx-firmware-linux-nonfree-2018-03-20-iwlwifi-fw-2018-03-02/lib/firmware \( -name 'WHENCE' -or -name 'LICENSE.*' -or \
        -name 'LICENCE.*' \) -exec rm -- {} \;
/nix/store/vbkpdyyryya4z8may50m45fqmh85kfnx-firmware-linux-nonfree-2018-03-20-iwlwifi-fw-2018-03-02
```
