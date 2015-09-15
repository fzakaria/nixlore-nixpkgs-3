From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Tue, 15 Sep 2015 04:30:05 +0000
Message-ID: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates no new derivations, although it does add (identical) copies of pixman and squid-3.5.1 due to the use of callPackages.

I also have to add explicit arguments to builderDefs packages; this is apparently a good thing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9869
base-commit: f3519eb040874d4271957aab987c65076ada6e14
