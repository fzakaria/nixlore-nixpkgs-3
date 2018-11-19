From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.{spl,zfs}: 0.7.11 -> 0.7.12
Date: Mon, 19 Nov 2018 00:04:06 +0000
Message-ID: <50460.c439738500@nixpkgs.nixlore.dev>
In-Reply-To: <50460@nixpkgs.nixlore.dev>
References: <50460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50460#issuecomment-439738500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50460&attempt_id=308f9dab-9da9-4465-ab6e-34572b2f2b23)

Attempted: nixosTests.installer.zfsroot

Partial log (click to expand)
```

}
' > /mnt/etc/nixos/configuration.nix
machine: exit status 0
machine: must succeed: nixos-install < /dev/null >&2
machine# > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > building the configuration in /mnt/etc/nixos/configuration.nix...
[  955.627420] systemd[1]: Starting Cleanup of Temporary Directories...
[  956.709857] systemd[1]: Started Cleanup of Temporary Directories.
building of '/nix/store/fb89hilfqv7hm1wb2p086pm039ndavff-vm-test-run-installer-zfs-root.drv' timed out after 1800 seconds
error: build of '/nix/store/fb89hilfqv7hm1wb2p086pm039ndavff-vm-test-run-installer-zfs-root.drv' failed
```
