From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python ecosystem improvements (placeholder issue)
Date: Fri, 30 Sep 2016 07:44:38 +0000
Message-ID: <1819.c250681109@nixpkgs.nixlore.dev>
In-Reply-To: <1819@nixpkgs.nixlore.dev>
References: <1819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1819#issuecomment-250681109
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @RonnyPfannschmidt Thanks for those ideas!

I was aware that Hydra-compatibility is an issue (didn't know that limitation of derivation not being able to call derivation though), so I probably should try @RonnyPfannschmidt's approach at first. Adding new packages and adding new dependencies for developed package would be a bit inconvenient, but for existing packages it would make default.nix look less scary (for non-nixers).

I hope to end up with something that I could document as an example workflow with nix.
