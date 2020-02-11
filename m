From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mono build broken
Date: Tue, 11 Feb 2020 15:40:04 +0000
Message-ID: <79841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79841
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
mono does not build on master right now. 3d1007716c2295162274cb9faceca494e29aa104

See https://gist.github.com/ajs124/cdf4bc7dcbe5f33867345f2f5eb57c42 for build logs.
The first one is from my hydra, the second one from a manual `nix-build`.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to build steam from master
2. Notice that mono does not compile

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
mono
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79841
