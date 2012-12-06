From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python build time dependencies should not be included in the sys.path at run time
Date: Thu, 06 Dec 2012 18:28:01 +0000
Message-ID: <210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported in IRC:

(19:23:05) shlevy: goibhniu: Well, $nose/lib/python2.7/site-packages/python-nose-1.2.1-nix-python-build-inputs.pth contains the path to python-coverage, presumably because coverage is a buildInput
(19:23:20) shlevy: goibhniu: But coverage is only needed at build time, this makes it a runtime dependency

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210
