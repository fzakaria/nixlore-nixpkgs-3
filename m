From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtasn1 bump to 4.16.0 broke darwin build, blocks nixpkgs-unstable
Date: Mon, 10 Feb 2020 17:42:58 +0000
Message-ID: <79749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79749
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The update in ee321af5f54d856d0fb42b20d1d4b98b664ff20b broke the darwin build.


**To Reproduce**
```
$ nix-build -A libtasn1
```
https://hydra.nixos.org/build/112020372

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `libtasn1`
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79749
