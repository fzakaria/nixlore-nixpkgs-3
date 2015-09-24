From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libmemcached on darwin
Date: Thu, 24 Sep 2015 16:03:11 +0000
Message-ID: <10040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10040
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build memcached and libmemcached on darwin. Memcached builds without changes (recent 1.4.24 does not due to clang warnings). Libmemcached requires a patch used in Homebrew.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10040
base-commit: 9d92bd7845a0fcf895a1e7c4ae95c908be673060
