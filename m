From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misleading comment in configuration.nix
Date: Tue, 26 May 2020 15:45:27 +0000
Message-ID: <88948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88948
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The NixOS `system.stateVersion` option in configuration.nix has the following comment:

> This value determines the NixOS release with which your system is to be
> compatible, in order to avoid breaking some software such as database
> servers. You should change this only after NixOS release notes say you
> should.

However, [the release notes](https://nixos.org/nixos/manual/release-notes.html) don't say anything about changing the `stateVersion`. I just upgraded my system from 19.03 to 20.03 and I'm not sure whether I'm supposed to update this option.

**To Reproduce**
N/A

**Expected behavior**
A comment that accurately describes under what conditions `system.stateVersion` should be changed and to what version it should be changed, or an updated release notes that explicitly instructs the user when and how to change `system.stateVersion`.

**Screenshots**
N/A

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

(Not sure who's responsible for this file and/or the release notes.)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88948
