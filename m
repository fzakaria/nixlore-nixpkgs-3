From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SmartOS support?
Date: Sun, 02 Feb 2020 17:46:46 +0000
Message-ID: <79101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79101
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'd like to know the status for SmartOS being or to be a supported platform?

I'm building GHC 8 (wip though), it's native package manager - pkgsrc only have 7.6.3 up to date, while its upstream BSD repository already has ghc-8.8, no one is working on the migration yet.

I have some experience to build custom ghc 8.6 with nixpkgs on linux and mac, and tend to use nixpkgs to finally automate the build (bootstrap via 7.6->7.10->8.2->8.4/8.6->8.8 version path seems necessary) of ghc 8.6 or 8.8.

But obviously nix installation to SmartOS is not straightforward atm (or I missed something?), so I'd like to ask about the feasibility with this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79101
