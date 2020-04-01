From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix setup-hook
Date: Wed, 01 Apr 2020 22:26:04 +0000
Message-ID: <84044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84044
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fixes byte compilation of, e.g., Helm without breaking builds using, e.g., `trivialBuild`.

See https://github.com/NixOS/nixpkgs/pull/82604#issuecomment-607201755

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84044
base-commit: b0a65d59538dbc45dcc0bd4f9fec5f1e5fce951f
