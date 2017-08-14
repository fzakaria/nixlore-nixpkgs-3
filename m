From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blueman: fix python wrapper mockup
Date: Mon, 14 Aug 2017 22:15:12 +0000
Message-ID: <28275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28275
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper missed $out in the python path, producing weird errors where
blueman could not find itself :-).

Fixes #28260.
/cc @abbradar as potential reviewer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28275
base-commit: cfda60042d9ecab8809e3dc0694908c6c39099c2
