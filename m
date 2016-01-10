From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Adopt OpenDKIM and add NixOS module
Date: Sun, 10 Jan 2016 04:49:41 +0000
Message-ID: <12289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12289
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adopts and fixes `opendkim` package and adds NixOS module which makes use of it. OpenDKIM can be used as a mail signing/verification daemon. It supports standard `milter` protocol, so it's easily pluggable into your MTA of choice.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12289
base-commit: 84817f80698812503ebada1374ea0863e83de41a
