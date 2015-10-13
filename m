From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamspeak_client: Fixed qt and quazip lib references.
Date: Tue, 13 Oct 2015 11:15:35 +0000
Message-ID: <10372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10372
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes some runtime quazip library reference, and forces qt55 instead of qt54 to be required, as teamspeak builds against the former.

Note: I am the maintainer.

Also see: #10356

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10372
base-commit: c84499968f311006ce0e5413926c90605a54befa
