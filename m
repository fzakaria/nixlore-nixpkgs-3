From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Thu, 29 Nov 2018 13:20:45 +0000
Message-ID: <49409.c442831014@nixpkgs.nixlore.dev>
In-Reply-To: <49409@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#issuecomment-442831014
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only failing package when running `nix-review pr 49409` is `python37Packages.Nikola`, but this is failing on master as well: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python37Packages.Nikola.x86_64-linux/all

I checked it locally and it doesn't seem to be related to your change (it wants `piexif>=1.0.3`, so your `piexif` bump won't break the installation)
