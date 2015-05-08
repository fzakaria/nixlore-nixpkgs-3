From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] This resolves crypto++ build problems on OSX
Date: Fri, 08 May 2015 00:23:18 +0000
Message-ID: <7756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7756
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also resolve NixOS/nixpkgs#6150 and NixOS/nixpkgs#6157 in a way that doesn't break other platforms. It essentially changes the makefile from using libtool to ar directly. As a note: I have only tested this in OSX 10.9.5 with some of the ocaml packages that depend on crypto++.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7756
base-commit: e50afd12b7647921a18336add9fd81e8798b3d6d
