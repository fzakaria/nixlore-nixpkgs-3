From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL 1.0.1s upgrade breaks libmusicbrainz
Date: Tue, 01 Mar 2016 21:21:17 +0000
Message-ID: <13605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13605
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Nixpkgs version: 15.09 rev 19de56397e7a3573a3139e8277e1adc261776efe

Build log: http://hydra.nixos.org/build/32645936/nixlog/1/raw

This is because 1.0.1s disables SSLv2 by default, which libmusicbrainz apparently relies on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13605
