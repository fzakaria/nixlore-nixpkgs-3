From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] riak: fix leveldb hash
Date: Tue, 15 Dec 2015 05:16:32 +0000
Message-ID: <11731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11731
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix wrong `leveldb` hash for riak.

Details:

```
nix-prefetch-url https://github.com/basho/leveldb/archive/1.3.1.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   117    0   117    0     0     92      0 --:--:--  0:00:01 --:--:--    92
100  318k  100  318k    0     0  89859      0  0:00:03  0:00:03 --:--:--  149k
path is ‘/nix/store/q8nykd3sxqb6jqywgxj8wzl5i5fwzhhf-1.3.1.zip’
1269wg9r8rwjj3ipnxsqyavkgk6v34yzc5kq4i814i5w2j6gc8cp
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11731
base-commit: b941f3b4d281f0f348e968d11f8e9b8947fe9683
