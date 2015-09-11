From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: The option `virtualisation.docker.storageDriver' is used but not defined.
Date: Fri, 11 Sep 2015 16:03:20 +0000
Message-ID: <9801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9801
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error on latest release-15.09 channel (15.09.308.2734724):

```
$ nixos-rebuild build -Q
building Nix...
building the system configuration...
error: The option `virtualisation.docker.storageDriver' is used but not defined.
(use ‘--show-trace’ to show detailed location information)
```

I'm guessing this commit caused it: https://github.com/NixOS/nixpkgs/commit/c2d1617b91ed4bb0b589d133da7f5428dd625b12

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9801
