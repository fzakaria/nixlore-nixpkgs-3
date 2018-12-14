From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage should set impureEnvVars for deps
Date: Fri, 14 Dec 2018 08:20:10 +0000
Message-ID: <52008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52008
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildBazelPackage should be setting impureEnvVars for the fetchAttrs to include http_proxy and https_proxy by default, per the Nix manual.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52008
