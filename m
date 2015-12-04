From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Kotlin
Date: Fri, 04 Dec 2015 23:41:17 +0000
Message-ID: <11473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11473
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is adding the latest Kotlin release (https://github.com/JetBrains/kotlin/releases/tag/build-1.0.0-beta-3594) as linked from the official website (http://kotlinlang.org/docs/tutorials/command-line.html)

Since this is my first nixpkg, I mostly followed what scala/default.nix was doing.
I verified the installation with `nix-env -f . -iA kotlin` and a subsequent compile and run on sample Kotlin source code.

The longDescription is taken directly from the Kotlin website (see http://kotlinlang.org/docs/reference/faq.html).
Verified the license is correct.

Let me know if I am missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11473
base-commit: 59823208a6a4373d20e6d5ba7abbf4228c9638a6
