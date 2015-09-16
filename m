From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rabbitvcs: init at 0.16
Date: Wed, 16 Sep 2015 22:33:46 +0000
Message-ID: <9895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9895
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only the CLI client because I'm not sure how to build nautilus-python.

I've tested a few things (logs, branches, settings) and they seem to work; committing fails due to a bug in the upstream code (relative vs absolute paths).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9895
base-commit: 6c6653a4372316571d57b71b7ccb717b274bc2cc
