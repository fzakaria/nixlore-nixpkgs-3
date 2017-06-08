From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc 7: Remove `cross` arguments and don't use stdenv.is*
Date: Thu, 08 Jun 2017 16:16:37 +0000
Message-ID: <26471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26471
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These changes were already done for the older GCCs, but 7 slipped through the cracks.

[@abbradar this is my fault when rebasing and old PR and not seeing yours :).]

###### Things done

No hashes should be changed whatsoever.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26471
base-commit: 3cb5d52dacba10121f7a20dbbd18a856f849a3a7
