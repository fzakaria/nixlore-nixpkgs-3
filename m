From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gjs: clean up
Date: Wed, 20 Nov 2019 23:02:56 +0000
Message-ID: <73841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Do not propagate spidermonkey, it is only needed gjs to link against.
* Split out dev output, any propagated dependencies should go there.
* Drop unnecessary sed, the readline thing is no longer there.

It is just 2.5 MB closure reduction but every megabyte counts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73841
base-commit: 6fb5b6be98f088acf95df77c07dba8355fd1a89b
