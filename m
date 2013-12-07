From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add ntopng package and nixos service module
Date: Sat, 07 Dec 2013 21:50:21 +0000
Message-ID: <1340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1340
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntopng is a high-speed web-based traffic analysis and flow collection
tool.

http://www.ntop.org/products/ntop/

Enable the service by adding this to configuration.nix:

  services.ntopng.enable = true;

Open a browser at http://localhost:3000 and login with the default username/password: admin/admin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1340
base-commit: 5acb97b972e4905393cc3a5d5e8cc1c132155d50
