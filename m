From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: fix python on darwin
Date: Wed, 19 Jun 2013 02:08:21 +0000
Message-ID: <648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/648
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- was not linking to the correct python library on darwin (using the OS
  X framework, which is not what we want)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/648
base-commit: f5f76e6446788af7b4cdbdaac3b0142d3a786488
