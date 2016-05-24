From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simp_le (and security.acme) is broken because certbot is too new
Date: Tue, 24 May 2016 21:28:46 +0000
Message-ID: <15680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15680
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Collecting acme<0.6,>=0.4.1 (from simp-le==0)
  Could not find a version that satisfies the requirement acme<0.6,>=0.4.1 (from simp-le==0) (from versions: )
```
### Steps to reproduce
```
nix-build -A simp_le .
```
## Technical details

nixpkgs: cc41cb30e33a071e4e5e86d277579fc02d0bf7de

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15680
