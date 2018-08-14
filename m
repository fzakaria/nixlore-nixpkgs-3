From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-index - not work
Date: Tue, 14 Aug 2018 07:38:13 +0000
Message-ID: <44996.c412782581@nixpkgs.nixlore.dev>
In-Reply-To: <44996@nixpkgs.nixlore.dev>
References: <44996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44996#issuecomment-412782581
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is not an issue with `nix-index`. It seems to be caused by a reference to non-existing `gnome2.gnome-keyring` from `haskellPackages.gnome-keyring` in `pkgs/development/haskell-modules/hackage-packages.nix`.  
@peti @basvandijk
