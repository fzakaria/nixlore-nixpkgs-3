From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnutls: 3.2.nix link on Darwin
Date: Wed, 19 Feb 2014 02:14:07 +0000
Message-ID: <1779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1779
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install gnutls on OS X 10.8 fails due to multiple definitions of `_gnutls_x86_cpuid_s`.
An upstream patch has been made, so apply that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1779
base-commit: 2f08652ccecf4233971f9296369cfc243685cecc
