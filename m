From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Harden our SSH configuration against Logjam attack
Date: Thu, 21 May 2015 10:04:59 +0000
Message-ID: <7920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7920
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://stribika.github.io/2015/01/04/secure-secure-shell.html provides some useful suggestions how to defend against weakness in the Deploying Diffie-Hellman key exchange, i.e. removing entries from `/etc/ssh/moduli` that are too small. We should implement those recommends ASAP.

Also, our version of Firefox appears to be vulnerable: visit https://weakdh.org/ to check.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7920
