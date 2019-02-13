From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefoxPackages.tor-browser: 8.0.5 -> 8.0.6
Date: Wed, 13 Feb 2019 23:09:20 +0000
Message-ID: <55738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55738
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- firefoxPackages.tor-browser: 8.0.5 -> 8.0.6

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.03
- Nix: nix-env (Nix) 2.1.3
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - Updated (2):
    - firefoxPackages.tor-browser
    - tor-browser-bundle

- On aarch64-linux:
  - Updated (1):
    - firefoxPackages.tor-browser

- On x86_64-darwin: ditto

/cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55738
base-commit: 01d8894c4d0f7fdd4f3534e6268b8e4c503d7258
