From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DBIx::Class fails to build (breaks Hydra)
Date: Tue, 14 Apr 2015 11:10:56 +0000
Message-ID: <7376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7376
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perlPackages.DBIxClass` fails to build on `nixpkgs` master or latest unstable channel (see build log [1](http://pastebin.com/RAhmTwSP)). Simple package update yields another test error, which I have no idea how to fix. This breaks Hydra builds. @edolstra ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7376
