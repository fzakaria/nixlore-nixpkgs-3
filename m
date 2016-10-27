From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Thu, 27 Oct 2016 16:08:18 +0000
Message-ID: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current bootstrap process goes from a binary 7.4 to 7.8 to 7.10 to 8.0 which as you might expect, takes _ages_. I'm getting conflicting reports on whether the bootstrap situation is better on Linux, but I think it'd be fairly straightforward to update the GHC bootstrap package to be 7.10 for Darwin. Is there a reason not to do that? The current situation makes things rather painful when you do a lot of stdenv work.

cc @peti @pikajude

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19926
