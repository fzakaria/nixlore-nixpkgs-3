From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8723bs: Only include in enableAllFirmware if valid
Date: Mon, 19 Jul 2021 00:24:59 +0000
Message-ID: <31619.c882141910@nixpkgs.nixlore.dev>
In-Reply-To: <31619@nixpkgs.nixlore.dev>
References: <31619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31619#issuecomment-882141910
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was accidentally undone. Now `rtl8723bs-firmware` is included twice: first unconditionally and then conditionally
https://github.com/NixOS/nixpkgs/blob/b1bda26ec09b2c3c57ca8a59b6359e62141e89d3/nixos/modules/hardware/all-firmware.nix#L50-L59
