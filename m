From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 apps have no widget themes
Date: Tue, 02 Dec 2014 20:01:39 +0000
Message-ID: <5053.c65294534@nixpkgs.nixlore.dev>
In-Reply-To: <5053@nixpkgs.nixlore.dev>
References: <5053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5053#issuecomment-65294534
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the moment (14.12) I thought we would define `GTK_DATA_PREFIX=$HOME/.nix-profile` and document that the user should install themes into his/her profile. Or we can just document that the user should do both :-)
