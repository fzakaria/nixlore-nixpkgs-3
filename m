From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locale settings are broken in 18.09.
Date: Wed, 31 Oct 2018 11:27:01 +0000
Message-ID: <49512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49512
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using `18.09`, I see the following during a nixops deploy. No such issues exists with `18.03`. Please add this to errata (and it there is no errata section in the release notes, please add one).

I kind of find it hard to imagine that I am the only one with this issue. So, if you have also seen this, it would be nice to hear something.

```
mars...........> perl: warning: Setting locale failed.
mars...........> perl: warning: Please check that your locale settings:
mars...........>  LANGUAGE = (unset),
mars...........>  LC_ALL = (unset),
mars...........>  LANG = "en_US.UTF-8"
mars...........>     are supported and installed on your system.
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.5, NixOS, 18.09.git.06fb025 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6377_954d1f4d`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49512
