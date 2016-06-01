From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwin build fails
Date: Wed, 01 Jun 2016 11:09:57 +0000
Message-ID: <15892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15892
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the [log](https://hydra.nixos.org/build/36509083/nixlog/1). This is caused by the recent changes to Qt's CMake modules which are necessary to support multiple outputs. I am exploring possible resolutions of this issue:
- Revert multiple outputs for Qt
- Rewrite Qt's CMake modules from scratch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15892
