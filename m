From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Unbreak Mac OS X build of OpenSSL 1.0.2.
Date: Mon, 22 Jun 2015 11:29:36 +0000
Message-ID: <8456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8456
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin-arch.patch that was needed for previous releases doesn't
apply, and also doesn't work anymore.  It builds fine without.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8456
base-commit: 88f4b75a00855c878624e465e1a83930aaa92858
