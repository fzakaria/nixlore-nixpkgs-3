From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamspeak_client: specify a custom, nonfree license
Date: Sun, 17 Jul 2016 02:58:14 +0000
Message-ID: <17028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17028
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It is reasonable to expect that specifying `allowUnfree = false` is sufficient to ensure a system comprising only libre software.  Previously, `teamspeak_client` would happily build even though it is clearly unfree per the usual definition, however.

cc @Jookia raised this issue on IRC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17028
base-commit: 62455c7db18f7d54cb5f393198b499ddd6ccae0a
