From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-serve: Add nixos module
Date: Thu, 14 May 2015 09:29:10 +0000
Message-ID: <7842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7842
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows sharing the Nix store of the machine as a HTTP binary cache simply by setting `services.nix-serve.enable = true`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7842
base-commit: 48534df2a4c0c090b4d1b8074c74fe807bb96b9e
