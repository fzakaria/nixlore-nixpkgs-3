From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-generate-config` multi-device file systems: only one luks device entry generated
Date: Sat, 18 May 2019 11:41:35 +0000
Message-ID: <44917.c493670555@nixpkgs.nixlore.dev>
In-Reply-To: <44917@nixpkgs.nixlore.dev>
References: <44917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44917#issuecomment-493670555
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Spass1966 The issue hasn't been resolved so far. My workaround was adding the missing LUKS device to the config manually and never regenerating the hardware-configuration.nix since then.

**Edit:** Actually I cannot currently check whether this issue still exists or not, as I have changed away from a setup with 2 LUKS volumes to just one.
Sorry, completely forgot about that
