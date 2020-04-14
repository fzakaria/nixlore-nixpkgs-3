From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wasmtime: Do not prefix version with `v`
Date: Tue, 14 Apr 2020 17:49:39 +0000
Message-ID: <85239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85239
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that this breaks the use of `nix-env -i wasmtime`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85239
base-commit: 1c951b1484ebf0efc2024dc5fad252bcefe5369b
