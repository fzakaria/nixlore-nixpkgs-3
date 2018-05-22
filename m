From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Tue, 22 May 2018 17:48:06 +0000
Message-ID: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't change any behavior, but extraordinarily simplifies `virtualHost` override via `options.services.nginx.virtualHosts.apply`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40932
base-commit: b7c73603745216a64bebdad627cfe4b4df364fcd
