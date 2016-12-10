From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cjdns can't create keys in /etc
Date: Sat, 10 Dec 2016 09:31:04 +0000
Message-ID: <21038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21038
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With cjdns enabled, the service complains that it can't create the necessary
keys in /etc

```/nix/store/9ms47qxfd0qrxn4s689m9pbdrds57d59-unit-script/bin/cjdns-pre-start: line 9: /etc/cjdns.keys: Read-only file system```



### Steps to reproduce

```services.cjdns.enable = true;```

## Technical details

* System: 17.03pre96925.1c50bdd (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre96925.1c50bdd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21038
