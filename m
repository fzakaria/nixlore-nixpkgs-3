From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: make pam_loginuid optional if in container
Date: Fri, 27 Jun 2014 09:03:01 +0000
Message-ID: <3104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3104
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed if `audit_control` is not dropped in container, like in `libcontainer` in `docker`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3104
base-commit: a229294c130f471afa3333d9679466688b3923d8
