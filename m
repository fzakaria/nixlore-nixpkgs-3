From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Provide a basic package for sensu.
Date: Mon, 30 Mar 2015 21:16:46 +0000
Message-ID: <7093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7093
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server currently starts without error messages (on OS X) if you also
install redis and rabbitmq-server and start their processes without any
further configuration:

$ redis-server
$ rabbitmq-server
$ sensu-server

Haven't tried much more yet, but will in a bit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7093
base-commit: cb9f2f850344fe0a533ec0d93614fce2565289f1
