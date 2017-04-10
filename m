From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Mon, 10 Apr 2017 15:30:56 +0000
Message-ID: <24772.c292985894@nixpkgs.nixlore.dev>
In-Reply-To: <24772@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#issuecomment-292985894
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both names are coming from 2010. I think having Linux made sense because the system string is `i686-linux`.  As you pointed out, this is not respected by other functions, so we might as well convert it to `pkgs_i686`, but I am afraid this might break more users than the NixOS argument.  In which case we should probably have both aliases for a while and remove the old one after X releases.
