From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Wed, 16 Sep 2015 22:10:42 +0000
Message-ID: <9893.c140909356@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140909356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, our default `videoDrivers` is `[ "ati" "cirrus" "intel" "vesa" "vmware" "modesetting" ]`, so likely no nouveau would be tried.
