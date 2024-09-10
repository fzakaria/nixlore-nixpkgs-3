From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install/nixos-rebuild fails with "Out of memory" on systems with 512MB RAM
Date: Tue, 10 Sep 2024 14:29:16 +0000
Message-ID: <85148.c2341002137@nixpkgs.nixlore.dev>
In-Reply-To: <85148@nixpkgs.nixlore.dev>
References: <85148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85148#issuecomment-2341002137
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having this issue with 16 gb of ram, probably a bug

Depends what you're building and what your nix settings are.
This is either an RTM moment or the same as #320528, depending on what your scenario is.
Closing this as the main discussion is happening on the other issue.
