From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keybase service: Turn off debug logging
Date: Fri, 03 Nov 2017 18:50:42 +0000
Message-ID: <31202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31202
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Keybase is _extremely_ verbose with its debug output when run with `-d` (i.e. `--debug`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31202
base-commit: a9a26d98d0172e53af71d9fc9b6ee59eb772cec0
