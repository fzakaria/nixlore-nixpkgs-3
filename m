From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mumble build broken
Date: Wed, 19 Feb 2020 02:27:22 +0000
Message-ID: <80491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80491
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The rnnoise bump in b2492bc444dfab0bf809018a7af3fb6d277f6c98 broke the mumble build on master.

cc @orivej

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
mumble
rnnoise
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80491
