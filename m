From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/5]_Reverting_the_Chromium_version_bump_as_pepper_fails?= =?utf-8?q?_to_build_for_me_:=E2=80=A6?=
Date: Mon, 21 Sep 2015 14:34:37 +0000
Message-ID: <9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9979
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… ninja: build stopped: subcommand failed.

Chromium does not build for me with this new version. The build errors out when trying to build pepper.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9979
base-commit: 6d42b79b29d7ecd98a942d46bcf362692d1e43c6
