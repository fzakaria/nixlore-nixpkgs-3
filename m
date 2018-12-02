From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer 13 doesn't accept connections on NixOS on 18.09 with KDE Plasma/sddm while logged in
Date: Sun, 02 Dec 2018 12:49:13 +0000
Message-ID: <51320.c443505082@nixpkgs.nixlore.dev>
In-Reply-To: <51320@nixpkgs.nixlore.dev>
References: <51320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51320#issuecomment-443505082
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what goes wrong with teamviewer and it should be probably better fixed. However as a alternative I can also recommend `xrdp`: https://github.com/Mic92/dotfiles/blob/master/nixos/vms/eddie.nix#L95 and using some remote desktop software such as remmina. This does not work well with firewalls without additional setup. However one can use a vpn, ngrok or even Tor.

Still teamviewer is quiet helpful when supporting friends and family on their windows machines so hopefully someone finds a fix.
