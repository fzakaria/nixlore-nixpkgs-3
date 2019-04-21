From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Sun, 21 Apr 2019 19:21:15 +0000
Message-ID: <59959.c485275911@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-485275911
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you were to use the auto-generated config, you'd have to enable `services.networking.wireless.userControlled`, which would add the following: https://github.com/NixOS/nixpkgs/blob/63e5b23bd30cb7839aa1736a0ce940a5f787262e/nixos/modules/services/networking/wpa_supplicant.nix#L8-L10

Maybe give that a try
