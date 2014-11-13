From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: add cscope support by default
Date: Thu, 13 Nov 2014 16:05:41 +0000
Message-ID: <4979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4979
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it cscope, hscope packages are almost useless. AFAICS the overhead is neglible, compared to ruby, lua, python support.

Debian, Ubuntu have vim with cscope support enabled by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4979
base-commit: 095516a30b1ed879e5377ad1796b5d5ab58a8fa6
