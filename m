From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In a nix-shell, ghc should ignore user-installed packages that conflict with nix-installed packages
Date: Sun, 19 Nov 2017 17:21:28 +0000
Message-ID: <31674.c345533569@nixpkgs.nixlore.dev>
In-Reply-To: <31674@nixpkgs.nixlore.dev>
References: <31674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31674#issuecomment-345533569
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, and what do I do with that understanding? Why are they interfering with packages that are explicitly requested as part of a sandbox? This isn't a case of something *working* because something is in the user package db, it's a case of something *breaking*.
