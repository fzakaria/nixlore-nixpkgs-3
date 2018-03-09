From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Martians don't just exist in Google
Date: Fri, 09 Mar 2018 13:37:07 +0000
Message-ID: <36646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36646
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My expectation is that features which can work in all cloud environments, should be all made available. 

This is an example of where this isn't the case.

`cd nixpkgs && ag log_martians`:

```
nixos/modules/virtualisation/google-compute-image.nix
296:    "net.ipv4.conf.all.log_martians" = mkDefault "1";
299:    "net.ipv4.conf.default.log_martians" = mkDefault "1";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36646
