From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Sat, 08 Apr 2017 09:45:12 +0000
Message-ID: <24717.c292707200@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-292707200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into this.  It's all rather old work, so I've forgotten much.  The change to respect `meta.outputsToInstall` only now got into release 1.11.8 (instead of always installing everything).

The nixpkgs change should be easy enough, but I suspect there's something wrong in nix (1.11.8) itself about this.
