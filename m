From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clean, generic, language-agnostic cross-compilation-aware core build infrastructure
Date: Fri, 02 Mar 2018 14:44:59 +0000
Message-ID: <36217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36217
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO @Ericson2314 fill this out


1. [ ] Make `mkDerivation` a wrapper that desugars the legacy input names as proposed above. No more `{propagated,}{Native,}BuildInputs` in bash.

2. [ ] Move away from autoconf terminology to `build`, `run`, `emit` (isomorphic renaming).

3. [ ] Make env hooks more coarse-grained, I see no use for the second axis for them.

Action item from https://github.com/NixOS/nixpkgs/issues/35543

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36217
