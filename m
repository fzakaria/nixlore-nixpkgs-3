From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Add peertube
Date: Fri, 03 Apr 2020 13:52:27 +0000
Message-ID: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a starting point for closing #46987. It is a complete rip-off of the nur package from @immae !

I still get an error though:

```
hash mismatch in fixed-output derivation '/nix/store/g731scscirib2qnnnzyn6pn08x4z9pvi-node-v10.19.0-headers.tar.gz':
  wanted: sha256:16f20ya3ys6w5w6y6l4536f7jrgk4gz46bf71w1r1xxb26a54m32
  got:    sha256:1df3yhlwlvai0m9kvjyknjg11hnw0kj0rnhyzbwvsfjnmr6z8r76
```

but its better than nothing, innit? Ideas and especially patches are more than welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84189
base-commit: 91ad566e18b28cc52bf7ed1ea13390929b2ec103
