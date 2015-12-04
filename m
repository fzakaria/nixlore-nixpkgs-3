From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtorrent: build with fallocate support
Date: Fri, 04 Dec 2015 17:53:55 +0000
Message-ID: <11464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11464
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't actually turn it on unless you say

```
system.file_allocate.set = yes
```

in the rtorrent config.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11464
base-commit: e9e6d62c59573e250c518e59a097cdf35a471ff8
