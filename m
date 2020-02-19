From: "scoates" <scoates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv won't install on current nixpkgs-unstable
Date: Wed, 19 Feb 2020 20:36:07 +0000
Message-ID: <80087.c588436849@nixpkgs.nixlore.dev>
In-Reply-To: <80087@nixpkgs.nixlore.dev>
References: <80087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80087#issuecomment-588436849
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to close this one since `nix-shell -p pipenv -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/477ea066ca1.tar.gz` (which is a build from today) fixes it. `nixpkgs-unstable` isn't being updated right now for unknown reason, but that's unrelated to this.
