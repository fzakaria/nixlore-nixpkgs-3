From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Fri, 05 Feb 2021 16:42:52 +0000
Message-ID: <77354.c774147167@nixpkgs.nixlore.dev>
In-Reply-To: <77354@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#issuecomment-774147167
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I'm quite new to Nix, and have never packaged anything for `nixpkgs`. 

I could probably port it to `nginx`, but I'm trying to understand why the service itself should be taking care of this, instead of being left to the user ?

I assume testing is mostly making sure the derivation builds, and probably also running correctly.
