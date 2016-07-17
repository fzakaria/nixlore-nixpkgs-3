From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos copySystemConfiguration: enable by default
Date: Sun, 17 Jul 2016 15:34:35 +0000
Message-ID: <16922.c233187808@nixpkgs.nixlore.dev>
In-Reply-To: <16922@nixpkgs.nixlore.dev>
References: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-233187808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does it work for users with modularized configuration.nix? Does only the configuration.nix file itself get copied, or also all referenced files?

As noted in the option's description, it's simple and only copies that single file, so the general usability seems rather limited to me.
