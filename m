From: "meteficha" <meteficha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Fri, 04 Sep 2015 00:33:32 +0000
Message-ID: <7357.c137610220@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-137610220
X-GitHub-Login: meteficha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some icons like gnome-photos and gnome-documents are not showing up.

Both apps have icons on `nixos-15.09`, so I guess this checkbox can be marked.

> Eventually add support for bluetooth. Partially done, gnome doesn't find any adapter.

If you keep `bluetoothctl` open, you can see that GNOME is able to start and stop scanning for devices whenever you enter and exit the Bluetooth settings.  Also, if you, for example, set up a pairing with a smartphone via `bluetoothctl`, the smartphone will then appear on the top-right menu as a possible internet connection.
