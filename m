From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mate: cleanup
Date: Sun, 03 Mar 2019 09:19:42 +0000
Message-ID: <56774.c469004072@nixpkgs.nixlore.dev>
In-Reply-To: <56774@nixpkgs.nixlore.dev>
References: <56774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56774#issuecomment-469004072
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, arch linux uses a systemd service for `xdg-user-dirs-update` instead of the xdg autostart.

- https://git.archlinux.org/svntogit/packages.git/tree/trunk/xdg-user-dirs-update.service?h=packages/xdg-user-dirs
