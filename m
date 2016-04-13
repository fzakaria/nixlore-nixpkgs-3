From: "yogsototh" <yogsototh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elasticsearch lack environment variables
Date: Wed, 13 Apr 2016 21:24:03 +0000
Message-ID: <14667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14667
X-GitHub-Login: yogsototh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The elasticsearch returns: "You must set the ES_HOME var"
### Steps to reproduce

```
> nix-shell -p elasticsearch
[nix-shell:~] elasticsearch
You must set the ES_HOME
```

or

```
> nix-env -i elasticsearch-1.7.2
> elasticsearch
You must set the ES_HOME
```
## Technical details
- System: Mac OS X El Capitan 10.11.4 (Darwin Kernel Version 15.4.0)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre80183.551296a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14667
