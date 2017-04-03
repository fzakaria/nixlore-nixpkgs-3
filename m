From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: xen-bridge serves invalid netmask
Date: Mon, 03 Apr 2017 07:58:39 +0000
Message-ID: <19883.c291073480@nixpkgs.nixlore.dev>
In-Reply-To: <19883@nixpkgs.nixlore.dev>
References: <19883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19883#issuecomment-291073480
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't see what could be wrong. Anyway, this looks like a separate issue that should be reported. There might be something wrong with the scripts under `systemd.services.xen-bridge` in [`xen-dom0.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/xen-dom0.nix).
