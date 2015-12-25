From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network-interfaces-scripted.nix: defaultGatewayWindowSize option fix
Date: Fri, 25 Dec 2015 00:51:53 +0000
Message-ID: <11943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe option defaultGatewayWindowSize is used very rarely, but when it is used there will be an error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11943
base-commit: ca277c2257ff981b47ad4b025712cc4f549267c8
