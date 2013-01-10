From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Platform fails to install on Mac OS X (thinks it's Linux)
Date: Thu, 10 Jan 2013 23:32:52 +0000
Message-ID: <255.c12124660@nixpkgs.nixlore.dev>
In-Reply-To: <255@nixpkgs.nixlore.dev>
References: <255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255#issuecomment-12124660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And do you have something selected in /etc/nixos/configuration.nix:nixpkgs.system? Default value is the builder system, which might even not be darwin... but I'm just speculating, don't really know how the default value arises here.
