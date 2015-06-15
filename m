From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add support for Windows in ansible
Date: Mon, 15 Jun 2015 18:37:55 +0000
Message-ID: <8349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8349
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I cannot test the disabling of windowsSupport:

if I try to run

`nix-env -f '<nixpkgs>' -iA ansible --arg windowsSupport false`
or even
`nix-env -f '<nixpkgs>' -iA ansible --arg windowsSupport \"false\"`

The result is always that ansible is built with pywinrm as a dependency

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8349
base-commit: 046ba6b7db940c8f70ee6fca0de28464febe4a4d
