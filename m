From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support: Add writeTextDir (forgotten commit for merged nixos modules)
Date: Sun, 23 Mar 2014 10:10:43 +0000
Message-ID: <2006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2006
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that my latest commits to nixos were missing this function.

This `writeTextFile` based helper function is especially usefull for writing a bunch of configuration files to root of the output folder

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2006
base-commit: ae8a8b5deb305e2e8884d9f34a91a7ab28b62b1b
