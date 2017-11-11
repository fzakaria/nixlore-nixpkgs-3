From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-bash-completions: 0.1 -> 0.2
Date: Sat, 11 Nov 2017 16:09:54 +0000
Message-ID: <31527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31527
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix stray print debugging line which stopped the script from working if `~/log/` didn't exist. ref: #31518

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31527
base-commit: 2f34d20ab1d21ec01293b3f7fcfc74abd865c9ee
