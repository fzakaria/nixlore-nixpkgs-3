From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added git-run to node packages
Date: Thu, 18 Sep 2014 11:04:28 +0000
Message-ID: <3108.c56024037@nixpkgs.nixlore.dev>
In-Reply-To: <3108@nixpkgs.nixlore.dev>
References: <3108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3108#issuecomment-56024037
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c as long as there are no packages used that have cyclic dependencies. I believe there is a PR to fix this by @offlinehacker 

The problem was with the ways to specify a git version of a package.
Circular dependencies are another (and less surprising) problem.

I am not completely sure _whether_ I can regenerate 
node-packages-generated.nix now (I tried and got an emty file, but that
may be because of network timeouts or something.
