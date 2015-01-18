From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcHEAD isn't HEAD
Date: Sun, 18 Jan 2015 22:46:07 +0000
Message-ID: <5836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5836
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was starting to build the `ghcHEAD` derivation but noticed that the date seemed quite old. Looking at the source it appears to actually build `ghc-7.10.20141222` which I think is the first release candidate for `ghc-7.10`. 

Maybe this package could have a better name or am I missing the intended purpose?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5836
