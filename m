From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.apache-airflow: broken on 20.03
Date: Fri, 28 Feb 2020 19:04:42 +0000
Message-ID: <81314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81314
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
ERROR: Could not find a version that satisfies the requirement pandas<1.0.0,>=0.17.1 (from apache-airflow==1.10.5) (from versions: none)
ERROR: No matching distribution found for pandas<1.0.0,>=0.17.1 (from apache-airflow==1.10.5)
builder for '/nix/store/p506y8fw0sgsgdnqf04yvs1ij144gdkf-python3.7-apache-airflow-1.10.5.drv' failed with exit code 1
```
https://hydra.nix-data.org/build/209

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
@costrouc @ingenieroariel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81314
