From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.8.0 -> 2.8.3
Date: Fri, 27 May 2016 14:10:03 +0000
Message-ID: <15752.c222156205@nixpkgs.nixlore.dev>
In-Reply-To: <15752@nixpkgs.nixlore.dev>
References: <15752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15752#issuecomment-222156205
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvinis 
- go to checkout of nixpkgs master
- apply patch

to check if package builds
- `nix-build -A git`

to check that things that use git build as well
- `nix-shell -p nox --run "nox-review wip"`
