From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcardiacarrest: 12.1-7 -> 12.2.8
Date: Sun, 03 Feb 2019 20:31:57 +0000
Message-ID: <55139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55139
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

Update.

# `git log`

- libcardiacarrest: 12.1-7 -> 12.2.8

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
  - Updated (1):
    - libcardiacarrest

- On aarch64-linux: ditto
- On x86_64-darwin: ditto

# Things done

- [X] Built before rebasing onto master.
- [X] Everything still works perfectly when overriding `libpulseaudio` with this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55139
base-commit: a0e9413efff1982eb91d3ffe655717dfa94aae55
