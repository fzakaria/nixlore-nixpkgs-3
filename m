From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: libgcrypt removal
Date: Tue, 22 Dec 2026 16:34:53 +0000
Message-ID: <573961.c7959010076@nixpkgs.nixlore.dev>
In-Reply-To: <573961@nixpkgs.nixlore.dev>
References: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961#issuecomment-7959010076
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly i think trying too hard here is misguided. The goal is to keep users safe, ideally at reduced maintenance burden. That means getting anything that actually matters to use a secure-by-default tls library, ideally with global knobs we can adjust from system level to pull the plug on anything problematic popping up on short notice (like emudhra recently). As long as a consumer of libgcrypt doesn't endanger a user *because* of that libgcrypt dependency, i don't see a big issue of keeping it.
