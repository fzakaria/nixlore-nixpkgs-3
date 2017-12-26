From: "andrewjss" <andrewjss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-chrome: add new dep on at_spi2_atk
Date: Tue, 26 Dec 2017 01:05:23 +0000
Message-ID: <33062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33062
X-GitHub-Login: andrewjss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #32978

###### Motivation for this change

Current google-chrome beta and fail to run because of a failure to open libatk-bridge-2.0.so.0.

###### Things done

- Build on NixOS
- Tested execution of google-chrome{stable,beta,unstable}
- Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33062
base-commit: ade98dc442ea78e9783d5e26954e64ec4a1b2c94
