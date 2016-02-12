From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Create utillinuxMinimal and utillinux (full).
Date: Fri, 12 Feb 2016 13:29:39 +0000
Message-ID: <12952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12952
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the change to fix #11637. Currently I am having problems with circular dependencies as it appears that system is still pulling in a utillinux with a non-null `systemd` argument even though I have told it to use `utillinuxMinimal`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12952
base-commit: d9739ebcc21a778eb0971361943126ab4b3043c9
