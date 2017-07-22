From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxml2 - xsltproc is missing
Date: Sat, 22 Jul 2017 18:03:34 +0000
Message-ID: <27569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27569
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `xsltproc` program is missing from the libxml2 package.

### Steps to reproduce
```
$ nix-shell -p libxml2
[nix-shell] $ xsltproc
bash: xsltproc: command not found
```

## Technical details

* System: NixOS 17.09.git.90afb0c (Hummingbird)
* Nix version: 1.11.13
* Nixpkgs version: 17.09.git.32a351a0aa
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27569
