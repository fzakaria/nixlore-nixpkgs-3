From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RescueTime doesn't work due to SSL CA certificates
Date: Mon, 05 Sep 2016 11:32:21 +0000
Message-ID: <18314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18314
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `rescuetime` is launched, it fails to check the status. The error message is:

```
Problem with network, please contact RescueTime Support. (77): Problem with reading the SSL CA cert (path? access rights?).
```
### Steps to reproduce

```
$ nix-env -iA rescuetime
$ rescuetime
```
## Technical details
- Nixpkgs version: Git revision `fa3062d1ef7802fc38ecb6a5b1e2748620c8b860`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18314
