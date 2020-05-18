From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Since installing texlive.combined.scheme-full, system updates cause recompilations
Date: Mon, 18 May 2020 03:11:02 +0000
Message-ID: <88045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88045
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Since I've added `texlive.combined.scheme-full` to my system's configuration.nix, it's compiling some tex related packages manually whenever I'm updating my system. Why is it not cached on hydra? Biber is broken for me with anything other than `texlive.combined.scheme-full`.

**Notify maintainers**
@veprbl

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.11, NixOS, 20.03.1896.025deb80b24 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1896.025deb80b24"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: texlive.combined.scheme-full
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88045
