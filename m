From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: amend the derviation name
Date: Wed, 16 Nov 2016 18:38:54 +0000
Message-ID: <20463.c261032676@nixpkgs.nixlore.dev>
In-Reply-To: <20463@nixpkgs.nixlore.dev>
References: <20463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20463#issuecomment-261032676
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I remember vaguely thinking about some use-case this change would break, i.e. some code uses the compiler's $name to compute its library installation paths, etc., and that won't work if the compiler is called differently.

Where would that most likely happen? We evaluated `haskellPackages` and no new derivations were generated from this change.
