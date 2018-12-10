From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tlslite-ng: init at 0.7.5, migrate tlslite references to it, delete tlslite
Date: Mon, 10 Dec 2018 12:38:39 +0000
Message-ID: <51664.c445801301@nixpkgs.nixlore.dev>
In-Reply-To: <51664@nixpkgs.nixlore.dev>
References: <51664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51664#issuecomment-445801301
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take the argument against aliasing, though if we end up having to backport for a security issue, it should get aliased over in the backport.
I can find some precedent (8 instances) in nixpkgs for `throw "deprecated 2018-12-10: use tlslite-ng instead";`
