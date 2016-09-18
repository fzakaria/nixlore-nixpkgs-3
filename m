From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Sun, 18 Sep 2016 16:00:23 +0000
Message-ID: <18731.c247855998@nixpkgs.nixlore.dev>
In-Reply-To: <18731@nixpkgs.nixlore.dev>
References: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731#issuecomment-247855998
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build nixos/release.nix -A tests.boot.biosCdrom` and `nix-build nixos/release.nix -A tests.boot.uefiUsb` pass.
