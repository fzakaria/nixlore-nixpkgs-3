From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thumbor doesn't work with Python 3
Date: Mon, 19 Mar 2018 07:45:10 +0000
Message-ID: <37362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37362
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The expression at https://github.com/NixOS/nixpkgs/blob/0f6286cc4b82ab2568ed53f99977b54c8e67fc56/pkgs/development/python-modules/thumbor/default.nix is compatible with Python 3, but Thumbor itself does not support Python 3, see https://github.com/thumbor/thumbor/issues/1035. I think Thumbor should fail to build under Python 3 for now until it is actually supported.

### Steps to reproduce

https://github.com/thumbor/thumbor/issues/1035

## Technical details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37362
