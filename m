From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Sun, 21 Oct 2018 19:23:30 +0000
Message-ID: <48715.c431696442@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431696442
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so SLNOS tor-browser fairy said that the OfBorg error above is https://bugzilla.mozilla.org/show_bug.cgi?id=1479540 which is firefox 60.2.1 incompatibility with rust fixed in 60.2.2.

I cherry-picked the fix into here, building now.

I checked that everything else in `firefoxPackages` still builds already.
