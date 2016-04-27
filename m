From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] npm2nix: 6.0.0
Date: Wed, 27 Apr 2016 20:25:14 +0000
Message-ID: <15045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15045
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a first PR to work towards what was discussed in  #14532 
- Add npm2nix package (using https://github.com/svanderburg/npm2nix/tree/reengineering2):

The reengineering branch by @svanderburg is a big improvement on `NixOS/npm2nix` version. I hope you are fine with me packaging it.

/cc @zimbatm 

**Edit**: I first tried to actually remove npm2nix from node-packages.json / node-packages-generated not realizing that the new npm2nix version generates output that is not compatible with the previous one. I amended it to only add the package for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15045
base-commit: d27caa486b03781768cacd7f17881f31adfe4ff8
