From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs: make swarmAddress configurable
Date: Sun, 26 Nov 2017 00:38:12 +0000
Message-ID: <32056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32056
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.ipfs.swarmAddress`

default:
```
"/ip4/0.0.0.0/tcp/4001", "/ip6/::/tcp/4001"
```

cc @elitak

Until then, just edit `/var/lib/ipfs/config` manually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32056
