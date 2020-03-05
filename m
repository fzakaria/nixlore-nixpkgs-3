From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbeaver: hash mismatch
Date: Thu, 05 Mar 2020 15:31:19 +0000
Message-ID: <81829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81829
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The dbeaver-ce-7.0.0 package has a hash mismatch

**To Reproduce**

nix-build -A dbeaver

**Screenshots**

Tested on master @ 05e6cc4944331e0e54ba05f5261d95102a4188d7

```
trying https://dbeaver.io/files/7.0.0/dbeaver-ce-7.0.0-linux.gtk.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 56.2M  100 56.2M    0     0  16.2M      0  0:00:03  0:00:03 --:--:-- 16.2M
hash mismatch in fixed-output derivation '/nix/store/cbrs4ld7dlwpblk1s752kbsgrgc318id-dbeaver-ce-7.0.0-linux.gtk.x86_64.tar.gz':
  wanted: sha256:0ggay9igpqwq016yzfz2dw3cjhlzadaml0hi06iqzhxljr86qm44
  got:    sha256:1fnvwndzny51z0zmdnlafdcxawsyz435g712mc4bjjj29qy0inzm

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81829
