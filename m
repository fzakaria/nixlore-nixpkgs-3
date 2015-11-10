From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fhs-env: symlink /usr/lib to libs for the main architecture
Date: Tue, 10 Nov 2015 21:05:04 +0000
Message-ID: <10946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10946
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `/usr/lib` a symlink to `/usr/lib64` in multiarch environments. Additional care is required to place 32-bit `ld.so` into `/usr/lib`. Also did several cleanups w.r.t. the change.

Closes https://github.com/NixOS/nixpkgs/issues/10944

/cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10946
base-commit: d8c5f4dd561e81ff2d9a7ec7e6672f5e33b7ef8b
