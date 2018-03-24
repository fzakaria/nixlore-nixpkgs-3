From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.tomahawk.x86_64-linux broken with qtkeychain 0.8.0
Date: Sat, 24 Mar 2018 22:54:37 +0000
Message-ID: <37746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37746
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The update to qtkeychain appears to have broken tomahawk. Here is the log:

https://hydra.nixos.org/build/71884942

Tomahawk probably needs this commit applied as a patch:

https://github.com/tomahawk-player/tomahawk/commit/00f602e10203b76fc28b4615868c567e6bd4ced4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37746
