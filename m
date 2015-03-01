From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: browserify is broken
Date: Sun, 01 Mar 2015 19:37:41 +0000
Message-ID: <6618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6618
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
module.js:338
    throw err;
          ^
Error: Cannot find module 'xtend'
    at Function.Module._resolveFilename (module.js:336:15)
    at Function.Module._load (module.js:278:25)
    at Module.require (module.js:365:17)
    at require (module.js:384:17)
    at Object.<anonymous> (/nix/store/8hg1lg6b1fwamfx65vbi8v7wl5a8b453-bin-module-deps-3.7.1/lib/node_modules/m
odule-deps/index.js:13:13)
    at Module._compile (module.js:460:26)
    at Object.Module._extensions..js (module.js:478:10)
    at Module.load (module.js:355:32)
    at Function.Module._load (module.js:310:12)
    at Module.require (module.js:365:17)
```
In module-deps project.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6618
