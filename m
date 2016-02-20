From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant starts before wlan interface is ready
Date: Sat, 20 Feb 2016 11:16:21 +0000
Message-ID: <13136.c186574925@nixpkgs.nixlore.dev>
In-Reply-To: <13136@nixpkgs.nixlore.dev>
References: <13136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13136#issuecomment-186574925
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goblin You should remove this then: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wpa_supplicant.nix#L160
