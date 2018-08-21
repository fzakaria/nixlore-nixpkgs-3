From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Tue, 21 Aug 2018 20:44:46 +0000
Message-ID: <39986.c414815794@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-414815794
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill You should be able to drop the overrides in all-packages.nix, that stuff is done in the stdenv phases now.
> 

Oooo very nice, makes this sort of thing much easier! Resolved commits, haha at this point it's almost entirely `s/llvmPackages_5/llvmPackages_6/g` :grin:.  Let's see.
