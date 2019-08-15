From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant failing to build on 19.03
Date: Thu, 15 Aug 2019 11:07:16 +0000
Message-ID: <66674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66674
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**


**To Reproduce**
`nix build -f channel:nixos-19.03 home-assistant`

**Expected behavior**
home-assistant builds

**Additional context**
Hydra log:
https://hydra.nixos.org/build/98271775

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.03.173251.56d94c8c69f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173251.56d94c8c69f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: home-assistant
# a list of nixos modules affected by the problem
module: home-assistant
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66674
