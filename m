From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: `licenseAllowed` -> `checkValidity`
Date: Fri, 27 Nov 2015 19:53:42 +0000
Message-ID: <11309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11309
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename and make it a true function (that can be re-used and could be
moved to the library).

This is factored out from https://github.com/NixOS/nixpkgs/pull/11094 because it is not changing what the code does.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11309
base-commit: 2de0dc1a185a2e36cc7c388852a98897f94e00cd
