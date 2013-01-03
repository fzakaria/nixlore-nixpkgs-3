From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python build time dependencies should not be included in the sys.path at run time
Date: Thu, 03 Jan 2013 20:56:12 +0000
Message-ID: <210.c11860399@nixpkgs.nixlore.dev>
In-Reply-To: <210@nixpkgs.nixlore.dev>
References: <210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210#issuecomment-11860399
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect @chaoflow or @shlevy have already fixed this. No python-nose-1.2.1-nix-python-build-inputs.pth gets created here when I install nose, only easy-install.pth
