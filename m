From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipse: update to 4.4.2
Date: Tue, 03 Mar 2015 17:58:01 +0000
Message-ID: <6648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6648
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated eclipse to version 4.4.2. I calculated the hash for the 32bit version with `nix-hash --type sha256 eclipse-SDK-4.4.2-linux-gtk.tar.gz`. Hope that is ok since `sha256sum eclipse-SDK-4.4.2-linux-gtk.tar.gz` returns a different result.

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6648
base-commit: c6d31ad7229344ba50086ccdcf6b86f47a3e2ded
