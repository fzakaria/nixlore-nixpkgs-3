From: "waywardmonkeys" <waywardmonkeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dylan: Remove old gwydion-dylan package.
Date: Fri, 12 Sep 2014 05:28:41 +0000
Message-ID: <4047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4047
X-GitHub-Login: waywardmonkeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gywdion Dylan compiler that was packaged here is old and this
package no longer builds. The Gwydion Dylan compiler is no longer
maintained, and has been replaced by the Open Dylan compiler which
is already packaged in Nix (opendylan).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4047
base-commit: 56411e9457f9d37be223b6c7f5b54600936d0284
