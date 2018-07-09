From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] unixtools refactor
Date: Mon, 09 Jul 2018 16:01:32 +0000
Message-ID: <43259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43259
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This refactors unixtools to make things easier to work with. Also remove ```watch``` command in favor of using procps-ng directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43259
base-commit: 98b525895546794aa79dce9dcb155b6a35b20622
