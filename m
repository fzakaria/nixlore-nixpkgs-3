From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflux-gui: 2016-09-21 -> 1.1.10
Date: Sun, 01 Oct 2017 09:50:21 +0000
Message-ID: <29015.c333365602@nixpkgs.nixlore.dev>
In-Reply-To: <29015@nixpkgs.nixlore.dev>
References: <29015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29015#issuecomment-333365602
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! You shouldn't replace `pythonPackages` with `python2Packages` in derivations. If you want to be explicit, set `pythonPackages = python2Packages` in `all-packages.nix`, although there is no need for that.
