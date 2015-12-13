From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corkscrew: fix darwin build
Date: Sun, 13 Dec 2015 22:33:42 +0000
Message-ID: <11692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11692
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

corkscrew ships outdated versions of config.{sub,guess}. Point to
automake version instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11692
base-commit: 10b8c8496a1361a607853088b47f3a14255bddb2
