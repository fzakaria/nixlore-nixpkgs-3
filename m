From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain paths don't link if multi outputs are used
Date: Fri, 23 Aug 2019 19:30:58 +0000
Message-ID: <65325.c524435628@nixpkgs.nixlore.dev>
In-Reply-To: <65325@nixpkgs.nixlore.dev>
References: <65325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65325#issuecomment-524435628
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like your PR installs all outputs. I can see why that may be considered undesirable. Fixing the issue where `nix-env -iA nixos.gnumake.info` doesn't actually install the info pages seems quite valuable though.
