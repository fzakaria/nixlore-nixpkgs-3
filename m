From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install Twisted
Date: Thu, 18 Sep 2014 09:42:25 +0000
Message-ID: <4135.c56016875@nixpkgs.nixlore.dev>
In-Reply-To: <4135@nixpkgs.nixlore.dev>
References: <4135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4135#issuecomment-56016875
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just want an environment with twistd, you could use `nix-shell -p python27Packages.twisted`, otherwise you might want to install python27Full (a wrapper which includes extra libraries).
