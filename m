From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typo in configuration option security.virtualization.flushL1DataCache
Date: Fri, 19 Jul 2019 00:20:24 +0000
Message-ID: <65044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65044
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The option `security.virtualization.flushL1DataCache`  is the only one written with the spell "virtualization". For consistency, it shoud be renamed to `security.virtualisation.flushL1DataCache` .

As a side note, searching for "virtualization" brings `security.allowSimultaneousMultithreading` as a result. and the word virtualization doesn't appear anywhere in the description.

### Steps to reproduce
Not applicable

## Technical details
Not applicable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65044
