From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Switch sourceforge links to mirror://
Date: Sat, 20 Aug 2016 14:22:02 +0000
Message-ID: <17868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17868
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the proper version of my previous botched PR, #16980. I've requested a revert on it because it hasn't been verified fully and some urls were ending up at sourceforge.net/publish after a few redirects.

I've checked file hashes and made sure that they are working with multiple mirrors properly, this time.

Sorry for the mess that was made, my carelessness has been immortalised in the project history now. :/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17868
base-commit: af15e057f48e25b22fb5c12bc48ec900e22fc706
