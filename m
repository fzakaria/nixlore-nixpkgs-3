From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod: "Unrecognized option --help, try --help"
Date: Thu, 21 May 2015 18:15:52 +0000
Message-ID: <7926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7926
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I know:

```
$ ./result/sw/bin/ghc-mod 
.ghc-mod-wrapped: No command given (try --help)
$ ./result/sw/bin/ghc-mod  --help
.ghc-mod-wrapped: Parsing command line options failed: unrecognized option `--help'
```

(Haskell package)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7926
