From: "ch1bo" <ch1bo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 09 Sep 2019 07:41:34 +0000
Message-ID: <43795.c529339372@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-529339372
X-GitHub-Login: ch1bo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I finally created a MR for `integer-openssl` to GHC: https://gitlab.haskell.org/ghc/ghc/merge_requests/1677

I guess I will also backport it to say 8.6.5 and 8.0.2 (for work). Which GHC version would benefit these efforts?
