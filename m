From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Additional redwax modules
Date: Mon, 30 Dec 2019 21:01:18 +0000
Message-ID: <76417.c569795365@nixpkgs.nixlore.dev>
In-Reply-To: <76417@nixpkgs.nixlore.dev>
References: <76417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76417#issuecomment-569795365
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dirkx I threw together a nixos test. Generally we don't make nixos tests for packages, just modules, unless there is a pressing need. *Personally* I think we should have tests for packages which do cool things like this one... :sunglasses: but I'll leave that decision up to someone else. Take a look and see if my test makes sense based on your pastebin: https://github.com/NixOS/nixpkgs/compare/master...aanderse:redwax

**NOTE:** There have been some [changes](https://github.com/NixOS/nixpkgs/pull/73113) to the `httpd` module since you created your PR so the configuration I have is a little bit off what you had.
