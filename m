From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elfutils-0.176 is broken on musl
Date: Fri, 13 Sep 2019 19:24:22 +0000
Message-ID: <68699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68699
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

https://hydra.nixos.org/build/100495889

```
configure: WARNING: "libc does not have argp"
checking for argp_parse in -largp... no
configure: error: "no libargp found"
```

Probably some patch around to run it. GHC now uses it by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68699
