From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add ZNC module
Date: Thu, 08 May 2014 20:32:08 +0000
Message-ID: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running a ZNC server on my NixOS machine. I'd like to move it into a module, which uses systemd to start and manage it.

How does this module look? I'm curious to hear about my creating a user and group, and about the uid and gid for those. Are we really managing a central list of these ids? That list says that there's a max of ~300 ids. Is that right? This doesn't seem like a sustainable thing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2582
base-commit: a391b55b31989fc90360d76790b72934769b9287
