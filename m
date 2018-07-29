From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] julia: remove unsupported versions
Date: Sun, 29 Jul 2018 09:23:54 +0000
Message-ID: <44191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We have many versions of julia that no longer receive upstream updates. julia 0.4 was also marked as broken start of this year.
As a result we cannot update libraries that break compatibility (https://github.com/NixOS/nixpkgs/pull/44137)
Also julia-git was removed since it was not updated in two years and older then current stable version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44191
base-commit: a8c9233529d8e740becf28c4a4d265c70d0664fb
