From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sane: *really* fix udev error
Date: Mon, 08 Feb 2016 23:15:12 +0000
Message-ID: <12883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12883
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#12874 tried to patch out the literal /bin/sh, but an additional space

sneaked in.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12883
base-commit: 0ee88cffca0dbc428501b7920c3b2bfe011a6420
