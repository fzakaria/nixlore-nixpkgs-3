From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plone2nix.py, and generating expressions for other large python programs
Date: Wed, 30 Jan 2013 00:21:23 +0000
Message-ID: <283.c12866925@nixpkgs.nixlore.dev>
In-Reply-To: <283@nixpkgs.nixlore.dev>
References: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283#issuecomment-12866925
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on an in-between solution, only using the --no-deps option for packages which have a direct circular dependency. I've disabled tests and quite a lot of packages are installed successfully e.g. accesscontrol and dependencies. Some packages are also missing dependencies.
