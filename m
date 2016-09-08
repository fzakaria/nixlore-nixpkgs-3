From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: npm2nix is broken
Date: Thu, 08 Sep 2016 14:36:11 +0000
Message-ID: <18442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18442
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-shell -p nodePackages.npm2nix

[nix-shell:~]$ npm2nix
module.js:327
    throw err;
    ^

Error: Cannot find module '/nix/store/5a8lcw2r1mjyca4n3yjrzd6d8m9ar3b2-node-npm2nix-5.12.0/lib/node_modules/npm2nix/lib/npm2nix.js'
    at Function.Module._resolveFilename (module.js:325:15)
    at Function.Module._load (module.js:276:25)
    at Module.require (module.js:353:17)
    at require (internal/module.js:12:17)
    at Object.<anonymous> (/nix/store/5a8lcw2r1mjyca4n3yjrzd6d8m9ar3b2-node-npm2nix-5.12.0/lib/node_modules/npm2nix/lib/command.js:3:1)
    at Module._compile (module.js:409:26)
    at Object.Module._extensions..js (module.js:416:10)
    at Module.load (module.js:343:32)
    at Function.Module._load (module.js:300:12)
    at Function.Module.runMain (module.js:441:10)
```
master from two or three days ago.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18442
