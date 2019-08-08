From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Thu, 08 Aug 2019 08:13:43 +0000
Message-ID: <43376.c519417040@nixpkgs.nixlore.dev>
In-Reply-To: <43376@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#issuecomment-519417040
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resurrected, but do not merge yet. Need to resolve a TypeError first:
```
clasp --version
/nix/store/q90cs1sqmjhg2sdksqal5qpyryag9hhs-node-_at_google_slash_clasp-2.2.1/lib/node_modules/@google/clasp/src/dotfile.js:97
    RC: dotf(exports.DOT.RC.DIR, exports.DOT.RC.NAME),
        ^

TypeError: dotf is not a function
    at Object.<anonymous> (/nix/store/q90cs1sqmjhg2sdksqal5qpyryag9hhs-node-_at_google_slash_clasp-2.2.1/lib/node_modules/@google/clasp/src/dotfile.js:97:9)
    at Module._compile (internal/modules/cjs/loader.js:701:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:712:10)
    at Module.load (internal/modules/cjs/loader.js:600:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:539:12)
    at Function.Module._load (internal/modules/cjs/loader.js:531:3)
    at Module.require (internal/modules/cjs/loader.js:637:17)
    at require (internal/modules/cjs/helpers.js:22:18)
    at Object.<anonymous> (/nix/store/q90cs1sqmjhg2sdksqal5qpyryag9hhs-node-_at_google_slash_clasp-2.2.1/lib/node_modules/@google/clasp/src/utils.js:52:17)
    at Module._compile (internal/modules/cjs/loader.js:701:30)
```
