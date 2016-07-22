From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Fri, 22 Jul 2016 20:34:28 +0000
Message-ID: <16273.c234649254@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234649254
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking much better! I'll give this another test here.

---

Reviewed 4 of 4 files at r6.
Review status: all files reviewed at latest revision, 1 unresolved discussion.

---

_[nixos/tests/gocd-agent.nix, line 30 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ1id5wPu9yvZRB482:-KNJJ0vaz3Y3UVlsxeUt:-322060204) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-agent.nix#L30)):_

*Previously, swarren83 (Shawn Warren) wrote…*
> Yes, I intend the test to check that the agent has registered.  I am thinking of capturing the json output from the curl and then checking fields for specific values.
>
> :thumbsup:  That sounds like a good test to me.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-:-KNJJ9JopsO18Rz77yFa:789240002)_
