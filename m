From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opera is out of date
Date: Sat, 19 May 2018 17:29:20 +0000
Message-ID: <40780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40780
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Opera is 3 major versions behind. 

CC: @dtzWill (one of the most recently active people on this)

### Steps to reproduce
```
grep version ./pkgs/applications/networking/browsers/opera/default.nix 
  version = "50.0.2762.45";
  name = "opera-${version}";
    url = "${mirror}/${version}/linux/opera-stable_${version}_amd64.deb";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40780
