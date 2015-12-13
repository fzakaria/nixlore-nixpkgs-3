From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] update nsd to 4.1.7 + update service module
Date: Sun, 13 Dec 2015 15:24:48 +0000
Message-ID: <11679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11679
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates NSD to 4.1.7 (first commit) and adds the `version` option to it's service module (new in 4.1.7). I do have this running in production without any problems.

@ whoever merges this: please have a look at https://github.com/NixOS/nixpkgs/pull/10991 as well. It's a great improvement that I would love to see in the next stable release and a merge would simplify maintenance and testing for me a lot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11679
base-commit: 8443067e44cac135ff59abde4bdc2b4445f73c61
