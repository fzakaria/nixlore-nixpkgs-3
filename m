From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update: new features for nix-template-rpm
Date: Wed, 04 Feb 2015 21:06:03 +0000
Message-ID: <6156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6156
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nix-template-rpm can now split the generated templates into
  a static part that goes into the nixpkgs tree
  a dynamic part that can be updated easily to track the rpm spec files
- add lookup mechanism for package names and package paths
- add mechanism to update existing nix-expression with new download files

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6156
base-commit: 643772777369229da75157e9192e3dd7bd2805fb
