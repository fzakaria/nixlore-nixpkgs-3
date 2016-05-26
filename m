From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run phantomjs
Date: Thu, 26 May 2016 12:57:24 +0000
Message-ID: <15719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15719
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With phantomjs2 installed, when running `phantomjs`, I get

```
phantomjs                                                                                              ~
Error executing phantom at /nix/store/i51xm2sih7nih5y20yxka04z77jhrc2b-nodejs-phantomjs-2.1.7/lib/node_modules/phantomjs/lib/phantom/bin/phantomjs
Error: spawn /nix/store/i51xm2sih7nih5y20yxka04z77jhrc2b-nodejs-phantomjs-2.1.7/lib/node_modules/phantomjs/lib/phantom/bin/phantomjs ENOENT
    at exports._errnoException (util.js:870:11)
    at Process.ChildProcess._handle.onexit (internal/child_process.js:178:32)
    at onErrorNT (internal/child_process.js:344:16)
    at nextTickCallbackWith2Args (node.js:437:9)
    at process._tickCallback (node.js:351:17)
    at Function.Module.runMain (module.js:443:11)
    at startup (node.js:134:18)
    at node.js:962:3
```
## Technical details
- System: 16.09.git.ccf29b7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15719
