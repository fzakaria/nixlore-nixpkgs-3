From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual build fails because of jing-trang blocking channels
Date: Sun, 08 Sep 2019 11:02:46 +0000
Message-ID: <68307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68307
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The jing-trang package fails to build. This blocks channels from advancing.

https://nix-cache.s3.amazonaws.com/log/7mvnpavvh5gcsprijv3ax1hz7m14m621-jing-trang-20151127.drv

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: jing-trang
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68307
