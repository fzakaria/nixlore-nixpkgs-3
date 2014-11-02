From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: Enable PPP_FILTER by default.
Date: Sun, 02 Nov 2014 14:14:18 +0000
Message-ID: <4780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4780
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pppd will try to use it to improve efficiency and complain if it's not available
(but is is not mandatory).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4780
base-commit: a6c21ccea93cb60d95f7e53cd244ac990445c576
