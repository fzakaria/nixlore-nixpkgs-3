From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Elm 0.19
Date: Tue, 21 Aug 2018 21:54:24 +0000
Message-ID: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP, it's now stuck trying to download elm packages for reactor.

I won't have time to work on this, hopefully someone can pick it up before 18.09 forks off.

Fixes #15800 

```
$ du -shc $(nix-store -qR /nix/store/hfbq8s60pjgc1j4dklxqsn7g20kmd31g-elm-0.19.0)


26M     /nix/store/rvmrk2ziwvz1rawkx4czriq6v8v1m8g4-glibc-2.27
5.6M    /nix/store/34dzxck5qjs8myz470lc4kxc2243wdr2-gcc-7.3.0-lib
696K    /nix/store/0ivn5z9i5vld64m0rh26v5iarjrad9i5-gmp-6.1.2
132K    /nix/store/bv8rivxx5i5rkwwncn7hnnih2wq9cy13-zlib-1.2.11
3.6M    /nix/store/hc0gl6iihj866n40xnpm8f1iqimdm5sx-openssl-1.0.2o
12M     /nix/store/vg9gmfgk7k9snjrkms00dbnn2ssijxd1-ncurses-6.1
14M     /nix/store/hfbq8s60pjgc1j4dklxqsn7g20kmd31g-elm-0.19.0
62M     total
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45448
base-commit: 27f66004194ca05f172c905b4f2d1c7aacf8cb06
