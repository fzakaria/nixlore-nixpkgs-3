From: "itcowed" <itcowed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: lens doctests take forever
Date: Sat, 27 Jun 2015 04:38:58 +0000
Message-ID: <8522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8522
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lens library provides the `-f-test-doctests` flag for disabling doctests. These take a really really really long time to run. If they have not, the code is still good.

Lens comes with a broad array of tests to verify it's functionality. These doctests are more to make sure no one gets an exception or type error when they copy a code snippet from the haddock.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8522
