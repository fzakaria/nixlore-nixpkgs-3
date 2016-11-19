From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option to disable binary cache
Date: Sat, 19 Nov 2016 05:19:19 +0000
Message-ID: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Setting `nix.binaryCaches = []; nix.trustedBinaryCaches=[];` doesn't do anything; it still uses the default caches.





## Technical details

* System: master
* Nix version: 1.11.4
* Nixpkgs version: master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20542
