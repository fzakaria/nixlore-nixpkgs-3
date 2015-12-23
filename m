From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Many of our NixOS services run as root and shouldn't
Date: Wed, 23 Dec 2015 17:05:44 +0000
Message-ID: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, they'd also be AppArmor'd and so on, but at the least they should get their own users, ideally in a way that we don't have to go manually add users for each individual service.

Anyone have a list of those modules handy so we can make this issue into a checklist? If not, I'll try to compile one later.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11908
