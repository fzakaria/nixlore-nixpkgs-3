From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing nixpkgs.ccl does not give me a ccl binary
Date: Wed, 28 Jun 2017 16:16:53 +0000
Message-ID: <26934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26934
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I don't get `ccl` in my path after `nix-env -iA nixpkgs.ccl`. Looking at the tree output of /nix/store/r8406pn0ngfmwpvlza45ghqlhgk52j5b-ccl-1.11 I see some binaries named `ccl` and `ccl64` that should be installed into my PATH, but are not. FWIW my PATH is 

```
/home/l/bin:/run/wrappers/bin:/run/wrappers/bin:/home/l/.nix-profile/bin:/home/l/.nix-profile/sbin:/home/l/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec
```

### Steps to reproduce

`nix-env -iA nixpkgs.ccl`

## Technical details

* System: 17.03.873.0c041520c3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.873.0c041520c3"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26934
