From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Backport perl: add .withPackages #59215 #60028
Date: Mon, 22 Apr 2019 19:54:41 +0000
Message-ID: <60037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60037
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports  #59215 and #60028 to 19.03

Undraft and merge only once #60028 has been validated and merged, please.

The initial commit (perl: add .withPackages) had two conflicts. The first one is a possibly missing perl update to stable (?) and the second one was with the signature where I think a cross-compilation change changed it (trivial to fix).

cc @volth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60037
base-commit: 4c57db81b15e1ff1c2a065d410544913729ad34a
