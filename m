From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ntopng: 1.2.1 -> 2.0.0
Date: Wed, 28 Oct 2015 12:46:30 +0000
Message-ID: <10668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10668
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It "seems" that _gnutls_ and _libgcrypt_ packages are not needed anymore, but i really didn't dived into that which is why i just commented them out.

Everything works _for me_, but i didn't performed any large tests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10668
base-commit: efd652965bbdbeca619210236eabe3b004c3f315
