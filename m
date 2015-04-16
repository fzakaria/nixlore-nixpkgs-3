From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Added Asterisk telephony server
Date: Thu, 16 Apr 2015 18:16:07 +0000
Message-ID: <7417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7417
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged the Asterisk telephony server. The derivation has a few hacks to the paths to make it behave better at runtime.

A NixOS module is forthcoming; I just need to iron out the config options and documentation. If the pull takes more than a few days, I will probably just push the module to this same branch.

The derivation itself works fine standalone without the module, given the runtime path hacks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7417
base-commit: 32bd96342796b44d62c9282cba10f0f51a179d36
