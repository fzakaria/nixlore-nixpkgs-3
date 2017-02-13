From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-rebuild: Don't rebuild nixos-rebuild when --fast is used
Date: Mon, 13 Feb 2017 21:06:28 +0000
Message-ID: <22758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22758
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling that it used to work this way some time in the past, but was changed at some point. Not sure if that was intentional.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22758
base-commit: 9775a26da39e72298bae1914ddec24799f80e33f
