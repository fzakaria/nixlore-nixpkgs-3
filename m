From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: z3: not installing z3_algebraic.h and other headers
Date: Wed, 04 Feb 2015 08:47:15 +0000
Message-ID: <6139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6139
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These headers are in the tarball being downloaded, they are just not getting copied into the right place.  Austin, I'll take a look at this in a few days if you don't already know the fix.  It mainly prevents the `haskell-z3` library from building.

Pinging @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6139
