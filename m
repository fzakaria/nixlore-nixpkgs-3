From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.django cleanup
Date: Tue, 06 Jun 2017 21:01:51 +0000
Message-ID: <26397.c306616096@nixpkgs.nixlore.dev>
In-Reply-To: <26397@nixpkgs.nixlore.dev>
References: <26397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26397#issuecomment-306616096
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FRidh 
deps
I did not go all the way through yet due to all the broken derivations. I think your approach of only using the same `django` everywhere to build everything is way cleaner, even if some derivations end up broken (because they expect a earlier version). Anyone who needs it should override the python packages set anyway.

I am currently running `nox-reivew` to see if some derivations should be marked as broken then it will be good for me.
