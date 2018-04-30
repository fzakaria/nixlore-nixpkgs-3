From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocaml: default to 4.06 on aarch64 (since 4.05 is broken there)
Date: Mon, 30 Apr 2018 06:08:06 +0000
Message-ID: <39706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39706
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml 4.05 (the current default in `nixpkgs`) is broken on aarch64. I don’t know how to fix it. Also, `nixpkgs` is not ready to have OCaml 4.06 as a default. Hence this workaround.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39706
base-commit: e96dc327c84022afa98a898ca8d9c2e3fa24b56a
