From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Sun, 18 Oct 2015 09:11:38 +0000
Message-ID: <10421.c148994437@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-148994437
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, except that `packageOverrides` from `configuration.nix` don't affect `nix-env` (sadly) which is configured separately in `~/.nixpgs/config.nix`. Example for that is on the wiki: https://nixos.org/wiki/Nix_Modifying_Packages#Creating_a_config.nix_File.
