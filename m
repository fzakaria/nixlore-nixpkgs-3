From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libewf: build failure
Date: Sat, 07 May 2016 15:05:08 +0000
Message-ID: <15289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15289
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libewf fails to build due to errors from undefined libuna symbols

It might be best to update to the latest version of libewf + dependencies: https://github.com/libyal

cc @7c6f434c
### Steps to reproduce

`nix-build "<nixpkgs>" -A libewf`
## Technical details
- System: 16.09-pre-2afb53c6e9384acf (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09-pre-b3a6cd525986d434

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15289
