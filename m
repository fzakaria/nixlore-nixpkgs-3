From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bump default LLVM to 6 (or maybe even 7?)
Date: Fri, 07 Sep 2018 17:32:29 +0000
Message-ID: <46326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46326
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably need to regenerate a new set of bootstrap tools for darwin soon and was thinking of possibly bumping the default LLVM on Darwin to 6. 7 isn't packaged yet but I could also just hold off if we're likely to package it soon.

I'd rather not have a `llvm = if isdarwin then 6 else 5` but I could also do that.

cc @LnL7 @grahamc @vcunat @shlevy @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46326
