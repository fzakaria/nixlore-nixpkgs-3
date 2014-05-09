From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] When auto-formatting ext devices, use the -F flag to make it work with u...
Date: Fri, 09 May 2014 12:38:34 +0000
Message-ID: <2587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2587
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...npartioned disks

Today, autoFormat fails if the device is not a partition. I think it makes sense to support unpartitioned devices too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2587
base-commit: ea36f3b86892263d172fa3d0d0d4ae00d82a0edc
