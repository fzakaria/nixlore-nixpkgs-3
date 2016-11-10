From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emacs: fix segfaults, add selinux capability
Date: Thu, 10 Nov 2016 04:39:51 +0000
Message-ID: <20305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20305
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes various segfaults in emacs 25.1
http://lists.gnu.org/archive/html/emacs-devel/2016-10/msg00917.html
https://debbugs.gnu.org/cgi/bugreport.cgi?bug=24358

The selinux addition is optional, but adds runtime capability to emacs.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @ttuegel 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20305
base-commit: 1b773f5e423963bf289752e58b6a87ce75320818
