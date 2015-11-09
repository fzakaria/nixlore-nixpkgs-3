From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp says bluetooth is on
Date: Mon, 09 Nov 2015 13:45:11 +0000
Message-ID: <10921.c155066562@nixpkgs.nixlore.dev>
In-Reply-To: <10921@nixpkgs.nixlore.dev>
References: <10921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10921#issuecomment-155066562
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you indeed have an enabled Bluetooth adapter. `config.hardware.bluetooth.enable` only enables services required for Bluetooth to work (and for GNOME to see it), but it doesn't touch the physical adapter.
