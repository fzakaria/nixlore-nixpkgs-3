From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Mk wrapper fixes
Date: Fri, 07 Oct 2016 13:59:31 +0000
Message-ID: <19328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 
fixes #2537
- [x] checked rendering of documentation

Two commits that are bundled because they both change `make-wrapper.nix` and force a mass-rebuild.

First one adds documentation to `makeWrapper` (also manual).
Second one makes `extraFlagsArray` local as discussed in #2537.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19328
base-commit: 150cddca6f3ee29b46d999e74a2be11b630b3975
