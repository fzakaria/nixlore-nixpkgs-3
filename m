From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Package for certificate-transparency
Date: Wed, 18 Nov 2015 11:50:41 +0000
Message-ID: <11122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11122
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps evhtp's version because 1.2.11 provides pkg-config
information which makes building certificate-transparency easier.

We need an openssl-enabled version of libevent and libevhtp; the default
builds don't include openssl so I used overrides to rebuild with openssl
support.

This has been tested with `doCheck = true;` to verify the tests actually pass :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11122
base-commit: c2c96a26e41caa411072696c75b50f853b5e409e
