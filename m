From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: libcryptui
Date: Sat, 11 Mar 2017 15:15:47 +0000
Message-ID: <23752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23752
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcryptui is an optional dependency of `evolution`. 

https://github.com/GNOME/libcryptui states it's likely to be deprecated, but meanwhile the last commit was as recent as yesterday, which seems to suggest only libcryptui2 is to be deprecated and not libcryptui3.

As long as Evolution uses the library, we could just ignore such remarks. What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23752
