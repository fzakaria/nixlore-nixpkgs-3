From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: add callCabal2nixWithOptions.
Date: Mon, 10 Sep 2018 12:18:01 +0000
Message-ID: <44424.c419892459@nixpkgs.nixlore.dev>
In-Reply-To: <44424@nixpkgs.nixlore.dev>
References: <44424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44424#issuecomment-419892459
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess @basvandijk I think we should bite the bullet on this, but also rewrite the function to take an argset instead of multiple arguments, such that next time, we can hide the addition of some field from the user without introducing `YetAnotherCallCabal2nixWithFeatureX`
