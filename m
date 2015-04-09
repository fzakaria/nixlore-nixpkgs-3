From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove nightly derivations for iojs
Date: Thu, 09 Apr 2015 17:59:58 +0000
Message-ID: <7295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7295
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging a random nightly version of io.js isn't going to help anybody, but making the derivation easier to understand makes it more maintainable.

See #7293 for rationale.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7295
base-commit: 859e2c53d6cdca4119020c89c938894c0544078d
