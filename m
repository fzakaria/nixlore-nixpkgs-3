From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Bump cachix/cachix-action
Date: Fri, 01 Jan 2027 18:58:57 +0000
Message-ID: <610248.patch.759a19756398@nixpkgs.nixlore.dev>
In-Reply-To: <610248@nixpkgs.nixlore.dev>
References: <610248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610248/commits/759a19756398e50ae8d23a7c386ce40e97c00017
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from ae1cbf444b9889291590b7d87f4b676406df16aa to db925c3132f7fabf33e4c53b1da69595cfb2405a.
- [Release notes](https://github.com/cachix/cachix-action/releases)
- [Changelog](https://github.com/cachix/cachix-action/blob/master/RELEASE.md)
- [Commits](https://github.com/cachix/cachix-action/compare/ae1cbf444b9889291590b7d87f4b676406df16aa...db925c3132f7fabf33e4c53b1da69595cfb2405a)

---
updated-dependencies:
- dependency-name: cachix/cachix-action
  dependency-version: db925c3132f7fabf33e4c53b1da69595cfb2405a
  dependency-type: direct:production
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit c4c5798bd6be7fb90a20da7cb0b44e350e6c4584)
---
 .github/workflows/build.yml | 2 +-
 .github/workflows/check.yml | 2 +-
 .github/workflows/eval.yml  | 2 +-
 .github/workflows/lint.yml  | 6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 4e8aa01c28dd..887da38797d5 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -60,7 +60,7 @@ jobs:
           # Sandbox is disabled on MacOS by default.
           extra_nix_config: sandbox = true
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index bd65bab9749c..565581089ca4 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -226,7 +226,7 @@ jobs:
 
       - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 5804c9f7abd0..c9457dcf9b34 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -188,7 +188,7 @@ jobs:
       - name: Install Nix
         uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index a03af938b9d1..964d4b17fc02 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -64,7 +64,7 @@ jobs:
 
       - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
@@ -90,7 +90,7 @@ jobs:
 
       - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
@@ -120,7 +120,7 @@ jobs:
 
       - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
