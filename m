From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrapy: init at 1.0.5
Date: Thu, 21 Apr 2016 22:36:14 +0000
Message-ID: <14878.c213145369@nixpkgs.nixlore.dev>
In-Reply-To: <14878@nixpkgs.nixlore.dev>
References: <14878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14878#issuecomment-213145369
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewkett if you're on nixos, the best way is to enable `nix.useChroot`. To build a specific member of the python package set, do `nix-build -A pythonPackages.myPackage`.
