From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment: remove sbin from PATH
Date: Sat, 06 May 2017 21:36:05 +0000
Message-ID: <25550.c299667319@nixpkgs.nixlore.dev>
In-Reply-To: <25550@nixpkgs.nixlore.dev>
References: <25550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25550#issuecomment-299667319
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note but for non-NixOS, ```/sbin``` still gets in PATH:

https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in#L88
