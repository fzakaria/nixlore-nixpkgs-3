From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium is not built on unstable or master
Date: Fri, 18 Mar 2016 21:34:06 +0000
Message-ID: <14034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14034
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium doesn't have successful builds since March 11 -- https://hydra.nixos.org/build/33283038 . The reason is "Output exceeded" (I haven't known that Hydra has output size limits, BTW). This includes latest unstable channel, so we don't have binary substitutions for Chromium on NixOS unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14034
