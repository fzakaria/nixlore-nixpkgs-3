From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ICU: various security vulnerabilities
Date: Mon, 06 Apr 2015 05:01:49 +0000
Message-ID: <7202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7202
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian security advisory DSA 3187-1 lists several; e.g. we are probably vulnerable to CVE-2014-7940 because `icu/default.nix` hasn't been updated since the CVE was released. Impact not clear, but a bunch of the CVEs say "...or unspecified other impact".

(Is this the right way to keep track of security vulnerabilities?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7202
