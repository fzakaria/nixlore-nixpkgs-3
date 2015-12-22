From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.boost: 1.59 -> 1.60
Date: Tue, 22 Dec 2015 09:54:13 +0000
Message-ID: <11878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11878
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://www.boost.org/users/history/version_1_60_0.html

I maintained the 1.59 version since it has specific patches for cygwin I cannot test. I do not have this platform available, so I did not test it.

From the list of patches applied to the 1.59 cygwin version, the following cannot apply to the 1.60 tree:
- cygwin-fedora-boost-1.54.0-locale-unused_typedef.patch
- cygwin-fedora-boost-1.54.0-python-unused_typedef.patch
- cygwin-fedora-boost-1.57.0-pool-test_linking.patch
- cygwin-fedora-boost-1.57.0-signals2-weak_ptr.patch
- cygwin-fedora-boost-1.57.0-uuid-comparison.patch
- cygwin-fedora-boost-1.57.0-move-is_class.patch
- cygwin-1.57.0-asio-cygwin.patch
- cygwin-1.57.0-context-cygwin.patch
- cygwin-1.57.0-filesystem-cygwin.patch

cc maintainers: @peti @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11878
base-commit: 26bd247921cd7373e06df473fa6d683fda37ed77
