From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undervolt doesn't work
Date: Tue, 19 Nov 2019 04:43:13 +0000
Message-ID: <73738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73738
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've never used undervolt, but I activated the service and then tried to use the CLI. Seems broken on `nixos-unstable`:
```
[nix-shell:~/code/nixcfg]$ undervolt 
Traceback (most recent call last):
  File "/nix/store/ccjn2n78p82b53850j46115ihcpcqm0i-undervolt-0.2.9/bin/.undervolt-wrapped", line 4, in <module>
    import re
  File "/nix/store/gpnm7i19lpj8p43mjrdw03d0hjalmskl-python3-3.7.5/lib/python3.7/re.py", line 143, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73738
