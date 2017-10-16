From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patches for WPA/WPA2 KRACK
Date: Mon, 16 Oct 2017 11:02:46 +0000
Message-ID: <30466.c336853659@nixpkgs.nixlore.dev>
In-Reply-To: <30466@nixpkgs.nixlore.dev>
References: <30466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30466#issuecomment-336853659
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hostapd` is hopefully AP-side (it will probably get released
simultaneously with `wpa_supplicant`, if there is anything to patch
there, though).

`wicd`, `networkmanager` etc. delegate encryption to wpa_supplicant.
