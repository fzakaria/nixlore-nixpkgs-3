From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] added sloc
Date: Tue, 26 Aug 2014 22:22:17 +0000
Message-ID: <3803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3803
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packed the node cli app sloc [sloc](https://github.com/flosse/sloc) with npm2nix and `nodePackages.buildNodePackage`.  However there is an alternative way to do, e.g. like @matejc [tried it](https://gist.github.com/matejc/54a793979455c265baaa). Which way do you recommend for the future?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3803
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
