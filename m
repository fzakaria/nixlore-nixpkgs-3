From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bomi: fix missing build dependency
Date: Fri, 01 Jan 2016 13:57:45 +0000
Message-ID: <12061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12061
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails without specifying qtquickcontrols as a build input.

Failing trunk build: https://hydra.nixos.org/build/29218219

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12061
base-commit: a413b8fde1f82474133491b84321897de1e44cae
