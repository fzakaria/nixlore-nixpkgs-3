From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Fri, 22 Jun 2018 00:48:09 +0000
Message-ID: <42324.c399286702@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399286702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=a3ce4cfa-567c-4d4e-aa3c-0dbc5972a7c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: libblockdev, libselinux, libsepol, lvm2, ntfs3g, parted, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```

Cannot nix-instantiate `pcsclite' because:
[31;1merror:[0m access to path '/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/default.nix' is forbidden in restricted mode

Cannot nix-instantiate `udisksMinimal' because:
[31;1merror:[0m access to path '/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/default.nix' is forbidden in restricted mode

Cannot nix-instantiate `volume_key' because:
[31;1merror:[0m access to path '/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/default.nix' is forbidden in restricted mode

```
