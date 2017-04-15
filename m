From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document distributed builds and add test case
Date: Sat, 15 Apr 2017 02:01:01 +0000
Message-ID: <24914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24914
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's time consuming to set up distributed builds properly, no test case for that mechanism as well.
When configured improperly, error messages are not very useful.

### Steps to reproduce

1. Open /nixos/modules/tests folder
2. grep for "distributedBuilds" and "buildMachines" options
3. Observe empty output

1. Open NixOS documentation (1 html page)
2. Search for "distributed"

## Technical details

* System: NixOS: up to 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24914
