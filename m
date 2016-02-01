From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Mon, 01 Feb 2016 17:18:04 +0000
Message-ID: <12613.c178076332@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-178076332
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too think that this is an issue having just spent half an hour figuring out why my `/tmp` is full. I'm trying to figure out when this changed because I deployed servers not too long ago that have `/nix` on the root disk, not on the 4G `/disk0` volume.
