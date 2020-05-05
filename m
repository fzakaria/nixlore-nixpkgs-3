From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sabaki SGF editor (Electron/Node)
Date: Tue, 05 May 2020 18:20:25 +0000
Message-ID: <86970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86970
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Sabaki is the most featureful SGF editor/viewer available. SGF is the file-format which backs game-records for the game Go/Baduk. Sabaki is also able to hook up to various Go playing backends such as the modern ML based AI engines.

Sabaki is Electron / Node based. 

I have tried to build it with node2nix, but the commands required for actually building Sabaki are not run. Sabaki is built with `npm run build`. I have tried to use nix-shell in conjunction with node2nix in order to run `npm run build` myself, and this works, the build process completes -- but the output is unpatched, resulting in "cannot find bash", etc.

I am not able to reason how to modify the node2nix artifacts to apply the correct patching required to get it to actually run. 

**Metadata**

* homepage URL: https://sabaki.yichuanshen.de/
* source URL: https://github.com/SabakiHQ/Sabaki
* license: mit
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86970
