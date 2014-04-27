From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not very helpful build error
Date: Sun, 27 Apr 2014 08:15:31 +0000
Message-ID: <2419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2419
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting:

```
note: keeping build directory `/tmp/nix-build-stage-2-init.sh.drv-30'
note: keeping build directory `/tmp/nix-build-issue.drv-7'
note: keeping build directory `/tmp/nix-build-etc-file.drv-17'
killing process 10353
killing process 10352
killing process 10351
killing process 10349
killing process 10343
error: failed to set up the build environment for `/nix/store/a30f0b7invxs2c1fnwy8ib512v241xcz-stage-2-init.sh.drv'
```

Doing 

```
sudo nixos-rebuild -I nixpkgs=. build
```

On nixpkgs/master @ 9a77b8e64f41cbfe682dc2bdaa8635ee01d41013

Is anyone else? Also how would I increase the verbosity in this kind of situation --show-trace isn't very helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2419
