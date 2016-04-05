From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opam missing 'unzip' runtime dependency
Date: Tue, 05 Apr 2016 06:14:38 +0000
Message-ID: <14466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14466
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce
- `nix-env -i opam`
- `opam init`

```
[ERROR] Missing dependencies -- the following commands are required for OPAM to operate:
          - unzip
```

It doesn't seem possible to do anything useful with opam without unzip installed.
## Technical details
- System: 16.03.498.f8a5d1e (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version:  "16.03.498.f8a5d1e"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14466
