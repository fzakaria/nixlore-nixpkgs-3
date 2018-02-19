From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: libQt5Qml segfault at startup
Date: Mon, 19 Feb 2018 15:41:56 +0000
Message-ID: <32577.c366729679@nixpkgs.nixlore.dev>
In-Reply-To: <32577@nixpkgs.nixlore.dev>
References: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577#issuecomment-366729679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Misc thought while poking around: could https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L20 be made conditional? Seems like a waste to regenerate cache every boot, especially now that sddm is using 5.10 by default?
