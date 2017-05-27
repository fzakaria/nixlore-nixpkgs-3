From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: wrap the executable
Date: Sat, 27 May 2017 11:18:56 +0000
Message-ID: <26151.c304445851@nixpkgs.nixlore.dev>
In-Reply-To: <26151@nixpkgs.nixlore.dev>
References: <26151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26151#issuecomment-304445851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you are using `nix-shell`. `nix-shell` opens a shell to develop a package, and therefore runs certain hooks, which you are now not interested in. Until we get a `nix run` command there's not much we can do about it.
