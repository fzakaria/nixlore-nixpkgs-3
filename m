From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could Google Chrome's regular requests to reinstall outdated versions of Chrome be disabled?
Date: Fri, 13 Mar 2020 03:38:02 +0000
Message-ID: <82464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82464
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This isn't really a bug, but I can't see any option to make a feature request. Google Chrome in the unstable repositories is currently outdated, which I'm not here to complain about &mdash; the reality is that this will inevitably happen from time to time &mdash; but it is somewhat irritating having Chrome semi-frequently saying through popups that it can't seem to update itself and that I should reinstall Chrome to fix this. Is it possible to fix this through say patching Chrome? Guessing that since Google Chrome is proprietary and provided as binaries this would be tricky at least. 

**To Reproduce**
Steps to reproduce the behaviour:
1. Install Google Chrome from nixos-unstable (I don't recall this happening with older releases of Chrome) when Chrome happens to be out of date.
2. Use it for a few hours and note how it sometimes reports such an issue and asks you to reinstall it. This is the pop-up box, it appears in the top right-hand corner of the browser, just below the menu icon:
![Screenshot_20200313_225718](https://user-images.githubusercontent.com/4717341/76623022-5c79eb00-657e-11ea-803b-8617fd90c8fb.png)


**Metadata**
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(fusion809): `"nixos-20.09pre215947.82b54d49066, nixos-unstable"`
 - channels(root): `"nixos-20.09pre215947.82b54d49066, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos-unstable`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: msteen
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82464
