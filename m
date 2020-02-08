From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zeek can't run with base script
Date: Sat, 08 Feb 2020 08:29:35 +0000
Message-ID: <79515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79515
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. can not load base script when running Zeek**

Version
``
 zeek -v               
zeek version 3.0.1
``
issue test output:
```
sudo zeek -i en0                                                            
error in /nix/store/dq63rmkjs9khg4p9gw9pqk4shxn4kpm1-zeek-3.0.1/share/zeek/base/protocols/dce-rpc/./main.zeek, line 51: "redef" used but not previously defined (DPD::ignore_violations)
```

2. if I want to deploy zeek with zeekctl how to do that 

@tobim  thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79515
