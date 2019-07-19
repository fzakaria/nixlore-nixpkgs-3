From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netpbm does not install libnetpbm.so symlink
Date: Fri, 19 Jul 2019 18:05:04 +0000
Message-ID: <65096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65096
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
no $out/lib/libnetpbm.so


### fix
Add     
```
ln -s libnetpbm.so.11 $out/lib/libnetpbm.so
```
to installPhase

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65096
