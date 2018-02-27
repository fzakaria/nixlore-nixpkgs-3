From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 14:50:17 +0000
Message-ID: <35569.c368902901@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368902901
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing where we don't run packaging tests has not been included in a release yet. I mostly added it for future compatibility: at the moment it should have no effect, since the mark doesn't exist in the version of the code we checkout.

Maybe it makes more sense to just remove it, and add it when we bump the version?

So yes, we stil need `sed`.
