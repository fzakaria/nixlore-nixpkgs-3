From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightTable console error
Date: Wed, 17 Feb 2016 13:22:55 +0000
Message-ID: <13067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13067
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I open the console in LightTable, this error is printed:

```
Error: ENOENT: no such file or directory, open '/nix/store/2fl3mgdh8k5pj2qgjjbc20z7bpqakg00-lighttable-0.8.1/share/LightTable/resources/app/user_compiled.js'
    at Error (native)
    at Object.fs.openSync (fs.js:549:18)
    at Object.module.(anonymous function) [as openSync] (ATOM_SHELL_ASAR.js:137:20)
    at Object.fs.readFileSync (fs.js:397:15)
    at Object.fs.readFileSync (ATOM_SHELL_ASAR.js:385:29)
    at c (file:///nix/store/2fl3mgdh8k5pj2qgjjbc20z7bpqakg00-lighttable-0.8.1/share/LightTable/resources/app/core/node_modules/lighttable/bootstrap.js:19310:91)
    at a (file:///nix/store/2fl3mgdh8k5pj2qgjjbc20z7bpqakg00-lighttable-0.8.1/share/LightTable/resources/app/core/node_modules/lighttable/bootstrap.js:19318:18)
    at Function.lt.objs.plugins.__BEH__load_js (file:///nix/store/2fl3mgdh8k5pj2qgjjbc20z7bpqakg00-lighttable-0.8.1/share/LightTable/resources/app/core/node_modules/lighttable/bootstrap.js:29948:33)
    at c (file:///nix/store/2fl3mgdh8k5pj2qgjjbc20z7bpqakg00-lighttable-0.8.1/share/LightTable/resources/app/core/node_modules/lighttable/bootstrap.js:6196:14)
    at a (file:///nix/store/2fl3mgdh8k5pj2qgjjbc20z7bpqakg00-lighttable-0.8.1/share/LightTable/resources/app/core/node_modules/lighttable/bootstrap.js:6236:18)
```

It goes away after the first start and everything appears to be working nonetheless.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13067
