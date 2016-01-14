From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker: enable journald support
Date: Thu, 14 Jan 2016 03:02:16 +0000
Message-ID: <12373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12373
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets the journald log driver read logs it has written to journald, to make them available to the Docker API.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12373
base-commit: 0fa58f4e0104d6fb3c44cdafeb8c343b8bac549e
