From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] i3: move dependencies to runtime
Date: Mon, 08 Feb 2016 04:37:32 +0000
Message-ID: <12873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12873
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleanup the environment by moving dependencies to runtime.
see https://github.com/NixOS/nixpkgs/pull/12463 comments for details:

> I'd sed -i the default i3 config file with the full store paths of dmenu and others (such as xterm or whatnot).

related to #12575

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12873
base-commit: ce99feec689b5c5832db1e344246110605e0e3b0
