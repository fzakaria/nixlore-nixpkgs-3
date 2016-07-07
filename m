From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to change all nix packages' RUNPATH to RPATH?
Date: Thu, 07 Jul 2016 18:36:20 +0000
Message-ID: <16767.c231168264@nixpkgs.nixlore.dev>
In-Reply-To: <16767@nixpkgs.nixlore.dev>
References: <16767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16767#issuecomment-231168264
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be achieved by dropping our patch for it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/binutils/default.nix#L21

Note that you'll have to build basically everything from scratch by yourself, if you take the simple direct approach.
