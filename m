From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardeningEnable and hardeningDisable not documented
Date: Fri, 23 Sep 2016 17:54:32 +0000
Message-ID: <18887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18887
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is the `Hardening in Nixpgs` section in the manual and both variables are listed, but it is not explained what types they are or what the semantics are (I first I thought `hardeningDisable = true;` would have an effect).

It gets worse because `mkDerivation` just forwards anything it gets and no error is thrown on wrong usage.

cc @globin @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18887
