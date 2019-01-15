From: "liamdawson" <liamdawson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't compile Firefox-64.0.2 on macos
Date: Tue, 15 Jan 2019 00:06:03 +0000
Message-ID: <53979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53979
X-GitHub-Login: liamdawson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I run `nix-env -iA nixpkgs.firefox` on my single-user install of Nix on my macos machine, it fails during the tests (reporting duplicate symbols during `test/writer`). [This gist is a full output of `nix-env -iA nixpkgs.firefox`](https://gist.github.com/liamdawson/62d968f04e16671bcf27752b54cbf52c).

### Steps to reproduce
`nix-env -iA nixpkgs.firefox`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(liamdawson): `"nixpkgs-19.03pre166316.15eb4c361c7"`
 - nixpkgs: `/Users/liamdawson/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53979
