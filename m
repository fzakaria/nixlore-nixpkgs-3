From: "tripokey" <tripokey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cntlm.password is broken and should be removed
Date: Tue, 09 May 2017 05:39:11 +0000
Message-ID: <25635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25635
X-GitHub-Login: tripokey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The description for services.cntlm.password indicates that it is a path to a password file, however it is in fact the actual password which is an optional field for cntlm.  

I propose that services.cntlm.password is removed as it interferes with other options for cntlm, extraConfig can be used for password if it is desired.

### Steps to reproduce



## Technical details

* System: 17.03.902.536d3cac2e (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1123.4a7a03913d"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25635
