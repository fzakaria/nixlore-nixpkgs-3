From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "bad substitution" error on darwin
Date: Tue, 22 Oct 2019 05:03:27 +0000
Message-ID: <71625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71625
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since this commit:
https://github.com/NixOS/nixpkgs/commit/bbc5b22ad82f89d2605ab91073012b12cabe87c3
Whenever I run commands like:
`nix-shell -p hello`
I get the following error:
```
/nix/store/v94xrmhkljhb44v2shcpv74gxg1ii1f1-cctools-binutils-darwin-wrapper/nix-support/setup-hook: line 140: ${role_pre}${cmd^^}=${cmd}: bad substitution
```

**Additional context**
My default shell is zsh, which has been the cause of some issues at times.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `""`
 - channels(val): `"nixpkgs-20.03pre197510.4b0508a5853"`
 - nixpkgs: `/Users/val/.nix-defexpr/channels/nixpkgs`
```

Paging @xzfc in particular. Let me know how I can help!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71625
