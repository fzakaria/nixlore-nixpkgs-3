From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] NetworkManager: openresolv support
Date: Fri, 28 Feb 2014 18:13:07 +0000
Message-ID: <1856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1856
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric This fixes up openresolv support in NetworkManager. IIUC, it will update your pull request #1828 if you pull it into the PR branch. I have tested, and this gives me correct DNS settings through openresolv; NetworkManager never touches `/etc/resolv.conf`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1856
base-commit: f2b05791b4b93921e6686e7a137158bc8ae0c13f
