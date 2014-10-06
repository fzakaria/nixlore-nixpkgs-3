From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Haskell Package Yesod to 1.4
Date: Mon, 06 Oct 2014 21:05:48 +0000
Message-ID: <4391.c58098714@nixpkgs.nixlore.dev>
In-Reply-To: <4391@nixpkgs.nixlore.dev>
References: <4391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4391#issuecomment-58098714
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand nix well enough yet I don't think. I thought the whole point was that we could have different versions of things in the mix at the same time.  I guess this sort of breaks down by mixing in a 3rd part packaging system like hackage.  I'd need two versions of Yesod at the same time in Nix I guess if I wanted to upgrade without breaking git-annex.  Seems overkill for one project dependency.
