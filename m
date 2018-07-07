From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools.buildImage: passthru image name and tag
Date: Sat, 07 Jul 2018 09:29:18 +0000
Message-ID: <43135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43135
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Image name and tag are sometimes needed to refer to image from configuration
and represent an indentifier that developer requested for a docker image.
This commit exposes image name, image tag and full image name
using passthru.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43135
base-commit: 6ea4c3d335c9c7cf121125f41820bb00aa3043b2
