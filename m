From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add grafana, A Graphite & InfluxDB Dashboard and Graph Editor
Date: Mon, 26 May 2014 14:51:24 +0000
Message-ID: <2760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2760
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**OLD:** This is nodejs npm grunt based javascript frontend package, that has to be built with grunt. I created  separate `package.nix` file with all npm build dependencies. While this is suboptimal(we already have `pkgs/top-level/node-packages-generated.nix`), i think it's better this way. What do you think @shlevy @garbas ?

**UPDATE:** I found prebuilt release, so this became really easy :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2760
base-commit: 3cffc089740f68dcc8b639f593cd20e65cb974e4
