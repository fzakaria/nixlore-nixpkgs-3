From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Mon, 10 Apr 2017 12:48:57 +0000
Message-ID: <24772.c292939419@nixpkgs.nixlore.dev>
In-Reply-To: <24772@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#issuecomment-292939419
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If so, we should probably just remove the `pkgs_i686` module argument, and add a release note with an example which highlight how to replace `pkgs_i686` by `pkgs.pkgsi686Linux`.
