From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udev: sane: fix udev error
Date: Mon, 08 Feb 2016 15:16:10 +0000
Message-ID: <12874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12874
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new udev checks that no script references any absolute /bin/sh
paths, so this patches that out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12874
base-commit: 37d67b0cdfbf6ce6cb57a4ada70e715275c0410f
