From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Mon, 17 Feb 2020 18:48:20 +0000
Message-ID: <79907.c587118822@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-587118822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great :heart:  I pushed 20.03 backports.

I believe the issue is fixed and shouldn't re-appear anytime soon.  Possible TODOs:
 - [ ] backport to 19.09.  It probably will keep evaluating without that, but we could have it cheaper (for the several remaining months).  It surely doesn't apply cleanly, but it should be a mechanical change.
 - [ ] still consider the approach from LnL; perhaps we can get even better performance thanks to that.
