From: "DiThi" <DiThi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: htop graphs are garbled in Konsole
Date: Thu, 02 Nov 2017 13:53:07 +0000
Message-ID: <31131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31131
X-GitHub-Login: DiThi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![image](https://user-images.githubusercontent.com/1127198/32329350-1daa40f8-bfdd-11e7-8d15-4443cbef3997.png)

### Steps to reproduce

* Open Konsole (stand alone app or in a kpart such as yakuake)
* Run htop

Result is bad with low CPU load, it's even worse with high load.

Using font Inconsolata (probably not related, after updating it had a variable width font)

## Technical details

* System: 18.03pre118631.66b63d2f5a (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre119086.737b466031
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31131
