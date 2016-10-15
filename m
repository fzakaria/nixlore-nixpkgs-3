From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add more nix-shell documentation
Date: Sat, 15 Oct 2016 11:13:17 +0000
Message-ID: <19533.c253977979@nixpkgs.nixlore.dev>
In-Reply-To: <19533@nixpkgs.nixlore.dev>
References: <19533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19533#issuecomment-253977979
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for that purpose we have `pkgs.buildEnv`, although in practice just using `mkDerivation` like you did works just as well.
