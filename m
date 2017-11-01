From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osx_private_sdk: reduce output size and remove it from runtime closures
Date: Wed, 01 Nov 2017 13:05:20 +0000
Message-ID: <31086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31086
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- reduces `osx_private_sdk` output size from 350MB to 0.5MB
- gets rid of it completely in runtime

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31086
base-commit: e0a36522a752694dbe5da303b44a2cc69fea0d11
