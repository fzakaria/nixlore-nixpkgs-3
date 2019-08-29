From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hlint: refresh ghc-lib-parser override and jailbreak
Date: Thu, 29 Aug 2019 12:33:24 +0000
Message-ID: <67678.c526164130@nixpkgs.nixlore.dev>
In-Reply-To: <67678@nixpkgs.nixlore.dev>
References: <67678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67678#issuecomment-526164130
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I created the patch *before* 30a31cc908f went in, and found that just updating to the based-on-8.8.1 release of ghc-lib-parser worked fine.

I agree, in light of bringing back the version hlint actually wants, this isn't needed.
