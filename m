From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase login doesn't work
Date: Mon, 16 Jan 2017 12:12:11 +0000
Message-ID: <21925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21925
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ keybase login
<type details>
ERROR no auth system available; consider upgrading your client if it's old (error 100)
```
## Technical details

* System: 16.09.1465.fd1dbe5 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1465.fd1dbe5

This is fixed in the latest version of keybase; cherry-picking 711a42e03aa44439142bb820319c0d61a6faa7ae onto my copy of nixpkgs and updating keybase fixed the issue for me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21925
