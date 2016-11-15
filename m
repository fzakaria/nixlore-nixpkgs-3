From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken package: Pitivi
Date: Tue, 15 Nov 2016 22:10:28 +0000
Message-ID: <20449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20449
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-env -iA nixos.pitivi`

On launch:
```
Could not import 'gi'. Make sure you have pygobject available.
```

## Technical details

* System: `17.03.git.33afbf8 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03pre95306.a24728"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20449
