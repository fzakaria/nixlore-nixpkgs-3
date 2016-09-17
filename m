From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sat, 17 Sep 2016 16:56:22 +0000
Message-ID: <18625.c247788336@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247788336
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally the esps would be mounted readonly, and only get remounted to be mutable on a nixos rebuild.
