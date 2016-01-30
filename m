From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm background config broken
Date: Sat, 30 Jan 2016 01:06:46 +0000
Message-ID: <12684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12684
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/a04a7272aa38ada45e694281071b720d4abbd0df set the services.xserver.displayManager.lightdm type to path, but it doesn't have to be a path. Before that commit, I was able to set it to a color, and it worked just fine. Please change this back!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12684
