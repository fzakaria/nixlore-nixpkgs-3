From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update skarnet packages & add ssl support to s6-networking
Date: Fri, 27 Jul 2018 07:13:39 +0000
Message-ID: <44145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44145
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should leave all skarnet packages in nixpkgs at their currently latest versions.
`s6-networking` gets `libressl` as additional input, so that it creates two new binaries, `s6-tlsclient` and `s6-tlsserver`.

cc other maintainer @pmahoney

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44145
base-commit: f8e8ecde51b49132d7f8d5adb971c0e37eddcdc2
