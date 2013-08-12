From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 18:27:44 +0000
Message-ID: <815.c22514283@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22514283
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing in setup.py, am i right @garbas?
On Aug 12, 2013 8:20 PM, "Bjørn Forsman" notifications@github.com wrote:

> Ah, of course, these are c library dependencies. I thought they were
> python modules (how silly of me). But what about this one:
> -      "zope.testing": {
> -        "buildInputs": [ "zope.location" ]
> -      },
> 
> Zope is pure python, right?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/815#issuecomment-22513747
> .
