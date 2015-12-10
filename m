From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-fhs-userenv: don't leak file descriptors
Date: Thu, 10 Dec 2015 16:07:04 +0000
Message-ID: <11602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11602
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This re-uses the capabilities documented in `Process.spawn` to avoid leaking
unecessary file-descriptors to the sandbox

I haven't tested the changes yet

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11602
base-commit: 54d6f1f683a448e094f31b5732c424c2467eaf8d
