From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typo in httpd warning (minor)
Date: Thu, 12 Jul 2018 15:15:55 +0000
Message-ID: <43420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43420
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just something minor but it's worth fixing.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix
line 659
The warning mistakenly prints an extra double quote at the end of it's line.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43420
