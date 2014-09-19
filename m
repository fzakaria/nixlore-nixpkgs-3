From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add support for IcedTea in Firefox
Date: Fri, 19 Sep 2014 02:19:10 +0000
Message-ID: <4157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4157
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to use firefox with IcedTea Java plugin instead of proprietary one. One should specify `firefox.icedtea = true` for that to work. Tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4157
base-commit: 1ff027b304d98e07c4ef23c6a6f873fb2ec0ccb1
