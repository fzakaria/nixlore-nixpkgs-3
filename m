From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gupnp-tools and releated packages: fix and update
Date: Sat, 11 Jan 2014 16:05:35 +0000
Message-ID: <1496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1496
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get the current gupnp-tools to build. This PR updates the related packages and
gupnp-tools and fixes the issues I were experiencing. I only tested this on linux, so further
testing is required for at least libsoup and gssdp (Maybe the other packages also work on other platforms?).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1496
base-commit: cdd86c7875c7e31b69d1a859c0f8c6a9deb3266f
