From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Firewall and VM Overcommit Options
Date: Sat, 03 Oct 2015 06:27:13 +0000
Message-ID: <10193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10193
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of these are common settings we have to enable for redis when using it in production. The motivation here is that now all of our redis config can be done with 'services.redis.*' settings.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10193
base-commit: 3a658f4c41d9e30c31d366f2388c69181e8cb3d1
