From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading spotify to 1.0.59 causes segfault
Date: Sat, 22 Jul 2017 14:40:48 +0000
Message-ID: <27560.c317187814@nixpkgs.nixlore.dev>
In-Reply-To: <27560@nixpkgs.nixlore.dev>
References: <27560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27560#issuecomment-317187814
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've issued #27563 which brings us back to Spotify stable. The question is, shouldn't this be the default policy anyway? We can have a spotifyTesting derivation as well, if we want to.

If we want to stay with stable, I'll close this for now.
