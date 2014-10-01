From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellcheck is packaged twice
Date: Wed, 01 Oct 2014 07:24:27 +0000
Message-ID: <4346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4346
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

In this commit I removed `development/libraries/haskell/ShellCheck` and renamed `haskellPackages.ShellCheck` (in `development/tools/misc/ShellCheck`) to `haskellPackages.shellCheck` (because lower case is more common).

I know that I should not edit these files manually, but at least, the information is there now. I guess that someone can fix the upstream stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4346
base-commit: 83fc5069f42d8cef238ff6a12efadbe497c778fc
