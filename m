From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make modulesPath work again in NixOS modules
Date: Wed, 27 May 2015 15:27:20 +0000
Message-ID: <8018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8018
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the recent modules change broke `modulesPath`. A remedy I've seen applied in a couple of places is to use `<nixpkgs>` paths, but those don't necessarily behave the same way in all contexts, so it would be nice to get the original functionality back. I still see evidence of `modulesPath` in the current code, so it seems like there might be some intent to support it, but the current implementation is somehow broken.

cc @nbp @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8018
