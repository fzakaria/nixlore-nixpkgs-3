From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sslscan expression produces empty output on darwin
Date: Mon, 04 Apr 2016 21:16:00 +0000
Message-ID: <14457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14457
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On `ad8857a81a05062ef8b9dd622f426a27662d1551`, the `sslscan` expression produces empty output on Darwin.
### Steps to reproduce

```
$ git rev-parse HEAD
ad8857a81a05062ef8b9dd622f426a27662d1551
$ nix-build -A sslscan
/nix/store/s4qq3g5z1qsm3nnm14bygmml7pl0z11l-sslscan-1.11.0
$ ls -l /nix/store/s4qq3g5z1qsm3nnm14bygmml7pl0z11l-sslscan-1.11.0
$
```
## Technical details
- System: Darwin
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: ad8857a81a05062ef8b9dd622f426a27662d1551 (from git)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14457
