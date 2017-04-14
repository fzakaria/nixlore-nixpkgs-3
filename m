From: "tholzschuh" <tholzschuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lxqt: fix packaging errors
Date: Fri, 14 Apr 2017 12:43:08 +0000
Message-ID: <24896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24896
X-GitHub-Login: tholzschuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current lxqt expression doesn't work in 17.03 because of the missing 'pkgs'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24896
base-commit: 464c237acb28d9671b6cf0ee6cb9f03e883072da
