From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtasn1 vulnerabilities (fixed in master)
Date: Sun, 12 Apr 2015 06:59:36 +0000
Message-ID: <7333.c92000496@nixpkgs.nixlore.dev>
In-Reply-To: <7333@nixpkgs.nixlore.dev>
References: <7333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7333#issuecomment-92000496
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out. Am I correct in thinking we don't have an easy way to apply this to everything affected without a mass rebuild right now (even with `replaceDependency` magic) so I might as well close this?

(I asked a more detailed (rambling) question about this on nix-dev just now.)
