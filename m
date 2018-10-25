From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add dhallPackages and add current Prelude
Date: Thu, 25 Oct 2018 19:14:05 +0000
Message-ID: <49116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49116
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dhall is a non-turing-complete programming language.

Waiting on https://github.com/dhall-lang/Prelude/issues/13

Should we update the `dhall.prelude` argument to point to `dhallPackages.prelude`? Or just keep it as-is, as the same version that is in the haskell source code?

cc @f-f @Gabriel439

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49116
base-commit: 330afca638ed8208bd53e11e5131208b27e983b9
