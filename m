From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for running nix from NFS - non-fatal removal of nix directories
Date: Mon, 12 Aug 2019 10:54:22 +0000
Message-ID: <22629.c520379000@nixpkgs.nixlore.dev>
In-Reply-To: <22629@nixpkgs.nixlore.dev>
References: <22629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22629#issuecomment-520379000
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying https://nixos.wiki/wiki/NFS#Nix_store_on_NFS the problem mostly disappeared. Occasionally a `.nfs` file still causes problems but I haven't run into this recently.
