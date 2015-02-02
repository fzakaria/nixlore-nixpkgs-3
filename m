From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libcap_progs: fix bash path
Date: Mon, 02 Feb 2015 21:10:01 +0000
Message-ID: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- in progs/capsh.c is the bash path hardcoded to '/bin/bash'
- this fix set's the path to '/var/run/current-system/sw/bin/bash'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6109
base-commit: b9cc04329b19119ae0b2a410868d014f3f82cf10
