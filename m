From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hotfixes for nixos-unstable
Date: Wed, 24 Jun 2015 09:29:55 +0000
Message-ID: <8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8480
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes changes like https://github.com/NixOS/nixpkgs/issues/7669 or https://github.com/NixOS/nixpkgs/issues/7859 break unstable.

This is a common problem with nixos-unstable, there are no hotfixes and it is not updated until all tests pass. That took more than a month last time.
Shouldn’t it be easy to do hotfixes on unstable by simply cherry-picking commits like NixOS/nix@c486176?

My problem here is that oftentimes there are breaking changes on unstable, which stay there for a long time. At least on master I get the fixes immediately (at the cost of having to rebuild the whole world every time).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8480
