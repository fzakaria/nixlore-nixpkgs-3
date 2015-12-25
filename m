From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rkt: align stage1 information with upstream source
Date: Fri, 25 Dec 2015 09:07:27 +0000
Message-ID: <11946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11946
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We rely on the upstream tests and hence should not change the
constellation.

See: https://github.com/coreos/rkt/blob/v0.14.0/stage1/usr_from_coreos/coreos-common.mk

Additionally add the "fly" stage1.

/cc @dgonyeo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11946
base-commit: 1a07ecf9c5b832963842201f60727ca67df4f22c
