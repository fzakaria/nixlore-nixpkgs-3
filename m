From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.virtualboxGuest.enable obsolete warning after updated in config
Date: Wed, 02 Sep 2015 02:51:39 +0000
Message-ID: <9600.c136918538@nixpkgs.nixlore.dev>
In-Reply-To: <9600@nixpkgs.nixlore.dev>
References: <9600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9600#issuecomment-136918538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because it's used internally https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/virtualbox-image.nix#L131.
