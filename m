From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to load postgreSQL plugins without service module
Date: Sun, 23 Sep 2018 00:39:28 +0000
Message-ID: <47200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47200
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have nix-2.0.4 + postgresql-10.4  install on readhat 7 server.
but the directory /nix/store/zzrphwnp8kzv4s5r4z1nqzn8hbnlsm7b-postgresql-10.4/share/extension/ is read-only filesystem, i can't copy the plugin into it.

i look into the service module solution, it use override to solve it. but i have no root rights, so what's the right way to do it under this situation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47200
