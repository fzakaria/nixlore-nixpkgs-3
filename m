From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux-headers: Remove stray linux headers 3.18 nix file
Date: Mon, 24 Apr 2017 19:32:51 +0000
Message-ID: <25187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25187
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In dced724c009a1646475373cc597ada385d46bde6 this derivation was unexposed along (in all-packages.nix) with the removal of linux 3.18: https://github.com/NixOS/nixpkgs/commit/dced724c009a1646475373cc597ada385d46bde6#diff-036410e9211b4336186fc613f7200b12L11174. I think this file was left behind by mistake.

###### Things done

grepped for the file name, it is unused.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25187
base-commit: 385844d5e981b12cbd216e54abf6d954fe6c48b7
