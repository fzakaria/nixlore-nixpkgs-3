From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust-bindgen: 0.19.1 -> 0.22.1
Date: Wed, 22 Mar 2017 02:07:18 +0000
Message-ID: <24198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24198
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch updates the `rust-bindgen` package from version 0.19.1 to
version 0.22.1.

This update includes changing the source of the package from
<https://github.com/Yamakaky/rust-bindgen> to
<https://github.com/servo/rust-bindgen>, per the instructions in the
former repository.

I have tested this change per nixpkgs manual section 11.1 ("Making
patches").

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24198
base-commit: 09e814c6810e26901fbb68659d858c9f3ed2de3e
