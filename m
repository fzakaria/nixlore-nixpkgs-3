From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Some cc-wrapper changes to better support darwin and clang
Date: Sun, 08 Feb 2015 19:21:20 +0000
Message-ID: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add a conditional flag for the c++ std lib (not used in this branch yet, but my next PR will use it)
- Build binaries that get linked by our own dyld (someday)
- Automatically add framework directories in the setup hook

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6237
base-commit: da3105d5385d6feb2b655c6d1ecbbbbc26a544c9
