From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build --run-env broken?
Date: Wed, 01 Aug 2012 08:47:24 +0000
Message-ID: <79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get at the moment.
```
$ nix-build --run-env '<nixpkgs>' -A gimp
warning: you did not specify `--add-root'; the result might be removed by the garbage collector
/nix/store/b48470bj4b8d4x6z5rr62924n30cwsiq-stdenv/setup:93: command not found: shopt
exitHandler:4: command not found: closeNest
runHook:2: bad option: -t
runHook:6: bad substitution
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79
