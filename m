From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: geos
Date: Thu, 31 Dec 2026 18:53:26 +0000
Message-ID: <609922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609922
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231185326.WBXgcoAm3x1m9_h2LKlrXr3gyXXIEwNff2osfESujL4@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Run darwin-rebuild, observe error.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/359494698

### Relevant log output

```console
99% tests passed, 1 tests failed out of 508

Total Test time (real) =   5.12 sec

The following tests FAILED:
    191 - unit-geom-Envelope (Failed)
Errors while running CTest
make[4]: *** [Makefile:91: test] Error 8
make[4]: Leaving directory '/nix/var/nix/builds/nix-37331-3758889900/source/build'
make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 2
make[3]: Leaving directory '/nix/var/nix/builds/nix-37331-3758889900/source/build'
make[2]: *** [CMakeFiles/Makefile2:1392: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/nix/var/nix/builds/nix-37331-3758889900/source/build'
make[1]: *** [CMakeFiles/Makefile2:1399: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-37331-3758889900/source/build'
make: *** [Makefile:615: check] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/f7g68a6k3h2hg5rc93rxh04nrq6v38gv-source`


### Notify maintainers

@imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609922
