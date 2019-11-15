From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Fri, 15 Nov 2019 04:57:43 +0000
Message-ID: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a question other than bug report, I have to create an issue to ask this as I've searched hard but found no one to reveal how the problem had been resolved, and I need help to distribute an experimental ghc branch as a runtime dep for my haskell package. I found nixpkgs works perfectly to auto fetch&build&install my ghc branch's sdist tarball, except this problem, which still persists in latest nixpkgs manual, as:

> 15.9.4.7. Builds using Stack complain about missing system libraries

though I verified the prebuilt ghc 8.6.5 does NOT suffer this anymore, while the one I built locally from exactly the same source does.

any tip is appreciated, thanks in advance!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73443
