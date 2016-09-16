From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 10:27:33 +0000
Message-ID: <18658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Systemtap is very useful in monitoring kernel and userspace execution. Apparently it got removed in january: https://www.mail-archive.com/nix-commits-bounces@lists.science.uu.nl/msg00047.html

I got this version working on kernel 4.7.3, though.
###### Things done
- Built on platform(s)
  - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [ ] Provide debug info for kernel and userland, in a way accessible to systemtap

---

master needs to be tracked in order to support recent kernels

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18658
base-commit: 0ffdb89d956c9daef80858c57040ffe2862164c6
