From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not getting binaries from the zalora repo for OSX 10.10
Date: Fri, 19 Jun 2015 20:02:05 +0000
Message-ID: <8419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like all installations end up compiling from source. 

In my 'nix.conf' I have:

``` sh
binary-caches = http://zalora-public-nix-cache.s3-website-ap-southeast-1.amazonaws.com/ http://cache.nixos.org/ http:\
//hydra.nixos.org/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8419
