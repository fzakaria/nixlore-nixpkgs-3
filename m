From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libyaml: Patch to fix CVE-2013-6393.
Date: Sat, 01 Feb 2014 10:45:38 +0000
Message-ID: <1658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1658
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used all the patches from the RedHat bugzilla thread at https://bugzilla.redhat.com/show_bug.cgi?id=1033990 .  Hopefully they fix the problem.

I haven't really tested this.  On my system this only causes LaTeX to be rebuilt, and I am guessing it is only some obscure LaTeX package that uses yaml.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1658
base-commit: ddf5841d74a6037197d0f8aa24a2f3ef9b6de1ba
