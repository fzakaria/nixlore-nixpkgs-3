From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: init at 4.2.2
Date: Mon, 27 Jun 2016 12:54:39 +0000
Message-ID: <16551.c228737126@nixpkgs.nixlore.dev>
In-Reply-To: <16551@nixpkgs.nixlore.dev>
References: <16551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16551#issuecomment-228737126
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that there are multiple places where it's done like here (importing `python3Packages`) but isn't our usual policy to specify version overrides in `all-packages.nix` (`callPackage .. { pythonPackages = python3Packages; }`)?
