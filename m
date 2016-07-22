From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Fri, 22 Jul 2016 19:41:56 +0000
Message-ID: <16273.c234637382@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234637382
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_[nixos/tests/gocd-agent.nix, line 30 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ1id5wPu9yvZRB482:-KNJ71SS72c8Pkd4ea9N:-1231646304) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-agent.nix#L30)):_

*Previously, grahamc (Graham Christensen) wrote…*
> This test doesn't really test that the agent has registered, are you intending it to?
>
> Yes, I intend the test to check that the agent has registered.  I am thinking of capturing the json output from the curl and then checking fields for specific values.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273)_
