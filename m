From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid ELF header
Date: Wed, 03 Aug 2016 01:05:50 +0000
Message-ID: <17463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17463
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can’t install applications, nor run some. When I try to install chromium, I get:

```
curl: error while loading shared libraries: /nix/store/sfypzdarn7pbmvqhw1vh4d73fl37j2qr-openssl-1.0.2h/lib/libssl.so.1.0.0: invalid ELF header
```

When I run directvnc, I get:

```
directvnc: error while loading shared libraries: /nix/store/hyraq5xzzb435724yfiby3rlrvvkrqz9-libjpeg-turbo-1.5.0/lib/libjpeg.so.62: invalid ELF header
```

There are other operations that are affected, that displays a similar message.
### Steps to reproduce

nix-env -iA nixos.chromium
## Technical details
- System: 16.03.1168.44b1d6b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1168.44b1d6b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17463
