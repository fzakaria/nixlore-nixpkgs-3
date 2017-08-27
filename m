From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild in nix-shell produces corrupt grub.cfg
Date: Sun, 27 Aug 2017 18:05:16 +0000
Message-ID: <28598.c325214396@nixpkgs.nixlore.dev>
In-Reply-To: <28598@nixpkgs.nixlore.dev>
References: <28598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28598#issuecomment-325214396
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should check for `$IN_NIX_SHELL`.
