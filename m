From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-fhs-chrootenv: add /etc/os-release from host
Date: Sat, 03 Oct 2015 12:46:05 +0000
Message-ID: <10205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10205
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows software inside the chroot to identify the host OS via the
standard /etc/os-release file.

---

I'm actually a bit unsure whether the chroot should be "opaque" or not, but I figure it's probably best to add /etc/os-release. (I guess there are other places where the host system info leaks in as well.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10205
base-commit: 51db26ee030d108cdcc7881264636829c7f944bc
