From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsigsegv tests fail with recent kernels
Date: Wed, 28 Jan 2015 15:04:37 +0000
Message-ID: <6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6028
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using kernel `3.14.29`, the check phase fails with exactly the same errors as was recently reported in their mailing list:

https://lists.gnu.org/archive/html/bug-libsigsegv/2015-01/msg00001.html

The original bug reporter suggested this fix:

https://build.opensuse.org/package/view_file/devel:libraries:c_c++/libsigsegv/libsigsegv-kernel-3.18.2.patch?expand=1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6028
