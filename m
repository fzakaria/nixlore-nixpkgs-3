From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rogcat.src
Date: Thu, 24 Dec 2026 20:52:00 +0000
Message-ID: <607040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607040
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224205200.WagXAUTJ79JADsC6L_I9ROM-Aprk1KtBCeI22GvtoMg@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Run `nix-build '<nixpkgs>' -A rogcat.src`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358355629/step/1

### Relevant log output
```console
N/A
```
### Additional context

This is the build log from ` nix-build '<nixpkgs>' -A rogcat.src`
```
this derivation will be built:
  /nix/store/msxb4b125scgy9glwxghj58y07dzxhwb-source.drv
resolved derivation: '/nix/store/msxb4b125scgy9glwxghj58y07dzxhwb-source.drv' -> '/nix/store/s5frq7l2mdmf4j2lig99rzqh4g302wms-source.drv'...
building '/nix/store/s5frq7l2mdmf4j2lig99rzqh4g302wms-source.drv'...

trying https://github.com/flxo/rogcat/archive/refs/tags/v0.5.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0

  0      0   0      0   0      0      0      0                              0
100 370.7k 100 370.7k   0      0 202.2k      0   00:01   00:01              0
100 370.7k 100 370.7k   0      0 202.2k      0   00:01   00:01              0
100 370.7k 100 370.7k   0      0 202.2k      0   00:01   00:01              0
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/s5frq7l2mdmf4j2lig99rzqh4g302wms-source.drv':
         specified: sha256-bQEpwDDzo1rQ5g99sWT9lHkFBfsrmlkIMtKMeL9sm70=
            got:    sha256-N5MbHPOGR/BJYUfPufk4y0MEb6asMD/MdlXU436rrxA=
error: build of resolved derivation '/nix/store/s5frq7l2mdmf4j2lig99rzqh4g302wms-source.drv' failed
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@genga898

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607040
