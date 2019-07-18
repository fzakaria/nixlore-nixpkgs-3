From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Thu, 18 Jul 2019 22:02:03 +0000
Message-ID: <65040.c513005735@nixpkgs.nixlore.dev>
In-Reply-To: <65040@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#issuecomment-513005735
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GNOME Control Center uses `CUPS_DATADIR`
> 
> * https://gitlab.gnome.org/GNOME/gnome-control-center/blob/master/panels/printers/pp-options-dialog.c#L888

Oops! That is what print-manager uses as well, I had it mispelled here
