From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: provide plugins for 0.10
Date: Wed, 30 Aug 2017 12:57:16 +0000
Message-ID: <28729.c325981709@nixpkgs.nixlore.dev>
In-Reply-To: <28729@nixpkgs.nixlore.dev>
References: <28729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28729#issuecomment-325981709
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the haskell set convention of the `withPlugins` taking the set itself, to cover @zimbatm's case we should just include `p.callPackage` or something like that that can be used to import a plugin expression with the current terraform as the base.
