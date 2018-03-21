From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coq: init at 8.8+beta1
Date: Wed, 21 Mar 2018 19:39:15 +0000
Message-ID: <37591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37591
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on darwin and debian.

Drops the `-opt` configure flag, which has been deprecated (and a no-op) since at least Coq 8.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37591
base-commit: d32ce054a2667c69993784e8e23a93b3759dbb76
