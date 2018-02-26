From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmeter: 3.3 -> 4.0
Date: Mon, 26 Feb 2018 14:07:35 +0000
Message-ID: <35655.c368514340@nixpkgs.nixlore.dev>
In-Reply-To: <35655@nixpkgs.nixlore.dev>
References: <35655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35655#issuecomment-368514340
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volhovm Do you refer to the `dontBuild = true` comment?

I can add that, but I still need that line because I am reordering the `checkPhase` to be before the `installPhase`.  Otherwise the check does not work.  Should I instead perform the `wrapProgram` in some other phase?
