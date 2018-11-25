From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aiohttp build fails (can't find idna-ssl)
Date: Sun, 25 Nov 2018 03:50:07 +0000
Message-ID: <51009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51009
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Collecting idna-ssl>=1.0.0 (from aiohttp==2.3.10)
  Could not find a version that satisfies the requirement idna-ssl>=1.0.0 (from aiohttp==2.3.10) (from versions: )                           
No matching distribution found for idna-ssl>=1.0.0 (from aiohttp==2.3.10)                                                                    
builder for '/nix/store/23m219pswwvkksv6gswa0137c8j6jrl7-python3.7-aiohttp-2.3.10.drv' failed with exit code 1                               
```

I have a potential fix. PR incoming.


### Steps to reproduce

I discovered this when trying to install `appdaemon`. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03.git.3a393ee (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/home/alexj/Documents/Repositories/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51009
