From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Some cc-wrapper changes to better support darwin and clang
Date: Mon, 09 Feb 2015 02:20:20 +0000
Message-ID: <6254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6254
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(a new version of #6237 against master)
- Add a conditional flag for the c++ std lib (will be used in another upcoming pure-darwin PR)
- Build binaries that get linked by our own dyld (someday)
- Automatically add framework directories in the setup hook

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6254
base-commit: c165f24208d770713934c0cd943255d54a73d35c
