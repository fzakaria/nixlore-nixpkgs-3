From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid installation instructions
Date: Thu, 17 Jan 2019 14:52:30 +0000
Message-ID: <54181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54181
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`sudo dd bs=1m if=nix.iso of=/dev/rdiskN` is not valid. 

The `m` needs to be `M`. 

```
 N and BYTES may be followed by the following multiplicative suffixes: c =1, w =2, b =512, kB =1000, K =1024, MB =1000*1000,  M  =1024*1024,  xM
       =M, GB =1000*1000*1000, G =1024*1024*1024, and so on for T, P, E, Z, Y.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54181
