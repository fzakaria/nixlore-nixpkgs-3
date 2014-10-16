From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] drop permission prestart from polipo service module
Date: Thu, 16 Oct 2014 15:00:26 +0000
Message-ID: <4553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4553
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chowning the cache directory can timeout the service, permissions
on this directory should never change without user intervention

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4553
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
