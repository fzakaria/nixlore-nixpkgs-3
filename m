From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09 unblock] grafana: Drop Frostman from maintainers
Date: Sun, 22 Mar 2020 00:07:58 +0000
Message-ID: <83109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83109
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frostman is not in maintainers-list.nix on 19.09.
This fails the build of the `channel` and `tarball` jobs on the small
jobset.

Follow-up of #83102

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83109
base-commit: 85600b725c71ba3ee908e89e087ebcd051ce65b5
