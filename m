From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser spellcheck doesn't work
Date: Sun, 18 Mar 2018 09:15:42 +0000
Message-ID: <37307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37307
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I run:
```
/nix/store/h8j3b3la9pd0j2a4z5cx1w8k24371jkh-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py install en-US
```
I get:
```
Traceback (most recent call last):
  File "/nix/store/h8j3b3la9pd0j2a4z5cx1w8k24371jkh-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 34, in <module>
    import attr
ModuleNotFoundError: No module named 'attr'
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.27-rt21, NixOS, 18.03.git.a619890 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(bart): `""`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37307
