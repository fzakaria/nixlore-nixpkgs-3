From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix version is not compatible cross linux os
Date: Thu, 19 Jul 2018 06:01:02 +0000
Message-ID: <43798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43798
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i export proxychains closure package from nixos4.14.52 to rhel6.

but it report the error:

```shell
[op@cms ~] proxychains4 curl www.google.com                                        
[proxychains] config file found: /home/op/.proxychains/proxychains.conf
[proxychains] preloading /nix/store/vjly36mdg7gn0hr08mwim37iz8l8khrm-proxychains-4.2.0/lib/libproxychains4.so
curl: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /nix/store/vjly36mdg7gn0hr08mwim37iz8l8khrm-proxychains-4.2.0/lib/libproxychains4.so)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43798
