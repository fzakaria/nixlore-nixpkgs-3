From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include Intel's libiomp.so in the MKL RPM unpack
Date: Wed, 19 Dec 2018 21:11:09 +0000
Message-ID: <52543.c448745140@nixpkgs.nixlore.dev>
In-Reply-To: <52543@nixpkgs.nixlore.dev>
References: <52543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52543#issuecomment-448745140
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review and merge @fridh!  While this is ready-to-go for Linux, someone with a Mac needs to find out the output hash for this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/mkl/default.nix#L63
