From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Configuration to use Nginx as reverse proxy.
Date: Mon, 04 Aug 2014 14:57:32 +0000
Message-ID: <3460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3460
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm trying to make nginx's configuration as reverse proxy more easy. The idea is to have something like e.g.:

services.nginx.reverseProxy = [{ servername = "your.server"; proxy = "http://127.0.0.1:3000"; certificate = "/root/ssl/your.crt"; key = "/root/ssl/private/your.key"; }  ];

Please let me know what you think about it and if you're interested in merging it into nixos.

Many thanks,
Thomas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3460
base-commit: 6c2763c3bf2ca6be4c71fd12ec99925599352591
