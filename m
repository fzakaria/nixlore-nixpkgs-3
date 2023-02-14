From: "umbertov" <umbertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No -lgfortran when gcc and gfortran are installed
Date: Tue, 14 Feb 2023 15:06:44 +0000
Message-ID: <61736.c1429895499@nixpkgs.nixlore.dev>
In-Reply-To: <61736@nixpkgs.nixlore.dev>
References: <61736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61736#issuecomment-1429895499
X-GitHub-Login: umbertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon the double post, i might also add that @FRidh 's answer didn't solve my problem, so I ended up looking up the definition of gfortran8 in `all-packages.nix`, and tweaking it to my need.
