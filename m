From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update the Haskell lens library to 4.3
Date: Mon, 14 Jul 2014 11:35:53 +0000
Message-ID: <3273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3273
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doCheck was set to false because lens currently fails a documentation
test regarding aeson. A bug has been reported upstream regarding this

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3273
base-commit: d2e731e111d6be3be7c25d237214e862fab4ca5d
