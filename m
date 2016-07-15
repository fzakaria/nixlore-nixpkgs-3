From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tests fail due to failure to download curl source
Date: Fri, 15 Jul 2016 11:52:28 +0000
Message-ID: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/37583672/nixlog/5/tail-reload

```
machine# building path(s) ‘/nix/store/ri8dxcvazsip0727gxgkw2nnlhgch52q-curl-7.47.1.tar.bz2’
machine# downloading ‘http://curl.haxx.se/download/curl-7.47.1.tar.bz2’... 
machine# error: unable to download ‘http://curl.haxx.se/download/curl-7.47.1.tar.bz2’: Couldn't resolve host name (6)
machine# builder for ‘/nix/store/by5si5whqjhpdvph061d3pkvzz05x4qx-curl-7.47.1.tar.bz2.drv’ failed with exit code 1
```

Reproduced locally but I can download curl fine. What does this mean?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16983
