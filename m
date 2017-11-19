From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to get sha256sum (or any other) of source archive?
Date: Sun, 19 Nov 2017 12:50:21 +0000
Message-ID: <31823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31823
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
output path ‘/nix/store/i1xf3x515ncsrpxlrda23z95r8xa3j37-source’ has r:sha256 hash ‘0xv8fm67p2wkkv86v68hxx5fkb7lm906cr5v8hl6bf2hcfhx94yi’ when ‘43aa7e99dc9a476199746398a1478f4346d67f28adbe1e6a2633f7b19eaca2d7’ was expected
```
But why?
I get this sum with command `sha256sum path_to_archive.tar.gz`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31823
