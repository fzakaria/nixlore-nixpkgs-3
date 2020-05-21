From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualisation: add vmware-image - correctly
Date: Thu, 21 May 2020 16:39:25 +0000
Message-ID: <88523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88523
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Follow up to #88474 and #88522
Add vmware-image, but _don't_ add it to `module_list.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88523
base-commit: fa186cd82c387f61c9ae77194660f5620ab39afd
