From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Wed, 29 Apr 2020 21:18:32 +0000
Message-ID: <86242.c621469759@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-621469759
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [release notes on GitHub](https://github.com/ipfs/go-ipfs/releases/tag/v0.5.0), the `ipfs repo fsck` command no longer exists as it is no longer necessary. We should remove it from `nixos/modules/services/network-filesystems/ipfs.nix`.

[https://github.com/NixOS/nixpkgs/blob/bb5e20e4c0e5df59ed9c192294ae9604c3170c76/nixos/modules/services/network-filesystems/ipfs.nix#L41](https://github.com/NixOS/nixpkgs/blob/bb5e20e4c0e5df59ed9c192294ae9604c3170c76/nixos/modules/services/network-filesystems/ipfs.nix#L41)
