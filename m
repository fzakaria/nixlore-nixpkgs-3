From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 22:28:26 +0000
Message-ID: <85418.c615964393@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615964393
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure you aren't using a module that uses the initrd secrets functionality under the hood (e.g. the initrd SSH module)? `nixos-option boot.initrd.secrets` might reveal something.

The initrd ssh module is the only secret I use. On my local PC (at the moment building krita) I don't have initrd ssh. On my server I have ssh, and there it is failing
