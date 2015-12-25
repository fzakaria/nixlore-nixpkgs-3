From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: How do I make a main library available to cmake sub directory builds?
Date: Fri, 25 Dec 2015 15:09:08 +0000
Message-ID: <11948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11948
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to make a nixpkgs derivation for opencc https://github.com/BYVoid/OpenCC Here is my work and build log: https://gist.github.com/ryantm/e0a9614b00d143e871f5 I am getting a problem where it seems like cmake sub-directory builds can't find the main library file that has already been built.

How do I make a main library available to cmake sub directory builds?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11948
