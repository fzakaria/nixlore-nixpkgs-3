From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] screen-message: clean up icon-theme.cache
Date: Tue, 06 Mar 2018 20:48:20 +0000
Message-ID: <36394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36394
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To remove the icon-theme.cache file from the output since it can cause collisions. Also change homepage field to something that exists.

CC @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36394
base-commit: 5eb70d3481f2a45300f036561b86e606ed8a14b8
