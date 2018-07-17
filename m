From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staging: virtglrenderer broken
Date: Tue, 17 Jul 2018 03:31:22 +0000
Message-ID: <43651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43651
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Another cause of being unable to build NixOS VM's (#43650 ).

...What's going on here, folks? :(

### Steps to reproduce
```console
$ nix build -I testpkgs=https://github.com/NixOS/nixpkgs/archive/dca7b10fd52371548870f7a8aba90c39574ca89e.tar.gz  '(import <testpkgs> {}).virglrenderer'
```
Build log: https://gist.github.com/dtzWill/eb4bd6cb8738017b9ff8cf3e3fcaaa48

Also seen by ofborg [here](https://github.com/NixOS/nixpkgs/pull/43648#issuecomment-405439267).

## Technical details

See other issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43651
