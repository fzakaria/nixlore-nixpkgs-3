From: "seschwar" <seschwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dict-de-any-igerman98: init at 20160407
Date: Sun, 22 May 2016 16:20:16 +0000
Message-ID: <15507.c220841239@nixpkgs.nixlore.dev>
In-Reply-To: <15507@nixpkgs.nixlore.dev>
References: <15507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15507#issuecomment-220841239
X-GitHub-Login: seschwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, ispell is deprecated. However this hunspell dictionary requires the `buildhash` executable which is included with ispell to build. That is the only reason for adding ispell to nixpkgs.

I had trouble to get a more minimal ispell to build. Therefore I just reused @bennofs' earlier pull request. Maybe we can slim down the ispell derivation.
