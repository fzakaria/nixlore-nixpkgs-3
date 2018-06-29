From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Fri, 29 Jun 2018 15:05:52 +0000
Message-ID: <20270.c401382778@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-401382778
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there aren’t any global conventions that could be documented

I'm not suggesting that there are _global_ conventions, and I'm not sure how Haskell comes into play. It is fine to already document local conventions (as parts of the manual, like `User’s Guide to the Haskell Infrastructure`, already try to do).

The idea is that somebody building packages needs to be able to look up in documentation when to depend on `gcc5`, when to depend on `gcc5.cc`, what `.cc` means in that case and so on.

Right now building packages as somebody who hasn't read all nixpkgs source code is a lot of guesswork; trying out random things and digging deep into the code is not what I want to do as a user. That is why I'm asking for these things to be documented.
