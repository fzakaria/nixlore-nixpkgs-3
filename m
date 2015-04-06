From: "itcowed" <itcowed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-plugins: update youcompleteme to build with latest llvmPackages
Date: Mon, 06 Apr 2015 16:22:25 +0000
Message-ID: <7217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7217
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let me know if there's a better way to migrate for the changes to llvmPackages.clang. it seemed like pulling in llvmPackages.clang-unwrapped would pull in the least dependencies so i used that

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7217
base-commit: eda06c4768dc5051320ab8aded60ab327125f546
