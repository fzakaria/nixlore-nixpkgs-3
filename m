From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab does not include Rails console (gitlab-rails)
Date: Sat, 22 Dec 2018 02:54:16 +0000
Message-ID: <52656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52656
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gitlab-rails` is not exposed in `gitlab` derivation. This is important for [debuggability](https://docs.gitlab.com/ee/administration/troubleshooting/debug.html).

### Steps to reproduce

`nix run nixpkgs.gitlab -c gitlab-rails`. Find that the tool is not installed.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52656
