From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amdadl-sdk: set license to unfree
Date: Fri, 31 Jan 2014 13:05:25 +0000
Message-ID: <1647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1647
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot auto build amdadl-sdk on hydra, so setting license to unfree disable
auto builds. I also remove amdadl license, because it's irrelevant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1647
base-commit: cdac4b69c97d539e96b2b03e963c29f8b28376be
