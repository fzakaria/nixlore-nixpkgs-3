From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pencil requires a lower version of xulrunner
Date: Tue, 08 Mar 2016 10:40:53 +0000
Message-ID: <13755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13755
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## System
- Kernel: Linux 4.4.0-2-generic #16-Ubuntu SMP Thu Jan 28 15:44:21 UTC 2016 x86_64 x86_64 x86_64 GNU/Linux
- System: Ubuntu
- Nix version: nix-env (Nix) 1.11.1
- Nixpkgs version: "16.03pre76763.be0abb3"
## Describe your issue here
``` bash
$  pencil 
Error: Platform version '44.0' is not compatible with
minVersion >= 36.0
maxVersion <= 42.*
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13755
