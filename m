From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sat, 12 Jan 2019 12:01:31 +0000
Message-ID: <53261.c453742065@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#issuecomment-453742065
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Then the user could opt against either by overriding e.g.
> > pkgs.ledger-autosync.override { ledger = null; } or just override the dependency itself.
> 
> But we need both for the checks...

Right. OK I'll put in the flag inputs a bit later today.
