From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] pythonPackages.google-cloud-*: init all 37 modules
Date: Sat, 03 Nov 2018 13:50:44 +0000
Message-ID: <49657.c435589436@nixpkgs.nixlore.dev>
In-Reply-To: <49657@nixpkgs.nixlore.dev>
References: <49657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49657#issuecomment-435589436
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this would require a lot of rebuilds and would possibly break people's configuration but I think that getting all the python package names in `nixpkgs` normalized is a first step before update automation could be considered. 

I think that a `generated.nix` is very doable and a great idea! With correct normalized package naming the only thing [this tool](https://github.com/costrouc/nixpkgs-dev-tools/blob/master/python/python-package-init.py)  this tool misses is extra packages and `checkInputs`. `default.nix` would get a lot shorter and simpler to write.

I would be willing to work on normalizing python package attributes and directories. And later possibly a `generated.nix` for packages.
