From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package naming guidelines contradiction
Date: Fri, 22 Jan 2016 10:51:52 +0000
Message-ID: <12539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12539
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I was working on #12538 I noticed in the the package naming guidelines:

> - The version part of the name attribute must start with a digit (following a dash) — e.g., "hello-0.3-pre-r3910" instead of "hello-svn-r3910", as the latter would be seen as a package named hello-svn by nix-env.
> - If package is fetched from git's commit then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also add "git" to the name - e.g., "pkgname-git-2014-09-23".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12539
