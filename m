From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable installing frameworks for qt
Date: Tue, 08 May 2018 21:02:12 +0000
Message-ID: <40187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40187
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Qt will not install things in the normal place on Darwin unless we add this flag. It just tells Qt to not install the framework and work in the normal "Unix" style where /lib & /include are installed to.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40187
base-commit: 882e08ced1b29fa0819198bf444922c52b3588c5
