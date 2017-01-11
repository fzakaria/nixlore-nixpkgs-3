From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update rustBeta and rustNightly
Date: Wed, 11 Jan 2017 10:19:41 +0000
Message-ID: <21800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21800
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
rustBeta is out of date, cargo as well. Nightly fails to build currently.

As the rust code has changed quite a lot recently, i needed to add more workaround to make it compile.
Those should be merged up to rustc.nix once stable hits those issues.

@Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21800
base-commit: 5746eec9fd8b0180b11a3bb7bde109d4c9217a6d
