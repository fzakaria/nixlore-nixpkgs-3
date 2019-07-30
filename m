From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please increment Jupyterlab
Date: Tue, 30 Jul 2019 02:24:00 +0000
Message-ID: <65586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65586
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Jupyterlab is on version 1.0.4 now, it looks like, but the Nixpkgs version is 0.35 or so. The problem is, the visualization library Altair requires Jupyterlab >1.0, and I don't have the wherewithall with Nix to increment this version myself. 

**To Reproduce**
Steps to reproduce the behavior:
1. Try to use Altair to produce a chart (i.e. with Jupyterlab)
2. Note that it requires Jupyterlab 1.0 or greater
3. Try to install Jupyterlab 1.0 or greater????

**Expected behavior**
Jupyterlab should be up to date. 

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
- python37Packages.jupyterlab
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65586
