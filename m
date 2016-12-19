From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireguard: 20161209 -> 20161218
Date: Mon, 19 Dec 2016 13:18:02 +0000
Message-ID: <21282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21282
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Upstream here. This is a rather important version bump. I made it because it's important, but I'm not a NixOS user. I computed the checksum like this:

```
zx2c4@thinkpad ~ $ ./nix-1.11.4/src/nix-hash/nix-hash --type sha256 --base32 WireGuard-0.0.20161218.tar.xz
0d5grn3jvc1byammwlq0hbpdbcs7d28fjarw8kam6fpcnalw2y4y
```

Hopefully that's correct.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21282
base-commit: 7199f1bd9470f6acabcfadddef50d4934727796e
