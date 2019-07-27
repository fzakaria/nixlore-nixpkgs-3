From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: e2fsprogs 1.45.2 transient failures
Date: Sat, 27 Jul 2019 13:44:06 +0000
Message-ID: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since we have e2fsprogs version 1.45.2 I've noticed transient failures of certain tests when building e2fsprogs. 

https://hydra.nixos.org/build/97065990

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: e2fsprogs
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65471
