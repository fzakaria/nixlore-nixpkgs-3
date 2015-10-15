From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use versioned tarball URL for chkrootkit.
Date: Thu, 15 Oct 2015 08:57:12 +0000
Message-ID: <10397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10397
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pointing at the latest version is fragile: Hash updates don't
follow source updates automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10397
base-commit: a0376d4666c9933428c9511076ed468129183973
