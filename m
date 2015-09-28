From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipses.plugins: add custom builder
Date: Mon, 28 Sep 2015 23:01:51 +0000
Message-ID: <10125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10125
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builder simply adds two convenience functions called `installFeatureJar` and `installPluginJar`, respectively. These functions reduce the need of code duplication and makes `buildEclipsePlugin` correctly install plugin JAR that require unpacking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10125
base-commit: b02c07641b1fc697a5811aa090f9156231b6f11f
