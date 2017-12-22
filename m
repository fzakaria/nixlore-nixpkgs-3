From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell MacOSX git checkout
Date: Fri, 22 Dec 2017 15:21:43 +0000
Message-ID: <32981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32981
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
How can I do a git checkout using nixpkgs (17.09 version) git on MacOSX? 

```
#! /usr/bin/env nix-shell
#! nix-shell -I nixpkgs=./nixpkgs --pure -i sh -p cacert git
SSL_CERT_FILE=????? git clone https://github.com/NixOS/nixpkgs.git 
```
Solve for ?????

returns something like 

```
fatal: unable to access 'https://github.com/NixOS/nixpkgs.git': error setting certificate verify locations:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32981
