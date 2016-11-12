From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache-httpd
Date: Sat, 12 Nov 2016 14:35:59 +0000
Message-ID: <20366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20366
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Introduce listen = [ { ip = "*"; port = 443; } ]; configuartion.
* deprecated port = 443 option which is no longer needed
* [x] Tested using sandboxing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20366
base-commit: aa0238ece0b54d870902fa7fb72b9de3d1cf4607
