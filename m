From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] import sysdig 0.1.81
Date: Tue, 06 May 2014 19:01:02 +0000
Message-ID: <2544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2544
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to deploy,

```
   environment.systemPackages = [ pkgs.sysdig ];
   boot.extraModulePackages = [ pkgs.sysdig ];
   boot.kernelModules = [ "sysdig-probe" ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2544
base-commit: 5b4006cddb23c82a1d132d273db3833698f3d880
