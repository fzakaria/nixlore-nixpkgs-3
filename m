From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpdf doesn't have icons on Darwin
Date: Thu, 01 Mar 2018 21:08:45 +0000
Message-ID: <36188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36188
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![missing icons](http://aspid.ru/~dump/xpdf.png)

### Steps to reproduce

```
wget https://nixos.org/\~eelco/pubs/phd-thesis.pdf
nix-shell -p xpdf --run "xpdf phd-thesis.pdf"
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/Users/user/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36188
