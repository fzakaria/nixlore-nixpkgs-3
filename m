From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: drawio
Date: Sat, 26 Dec 2026 20:20:40 +0000
Message-ID: <607754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607754
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

build

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/358199959

### Relevant log output

```console
Last 25 log lines:
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/akd7h4lh4bkmi02pjin3jh28g86vy05r-npm-lockfile-fix-0.1.1-dist
       > checking for references to /build/ in /nix/store/akd7h4lh4bkmi02pjin3jh28g86vy05r-npm-lockfile-fix-0.1.1-dist...
       > patching script interpreter paths in /nix/store/akd7h4lh4bkmi02pjin3jh28g86vy05r-npm-lockfile-fix-0.1.1-dist
       > shrinking RPATHs of ELF executables and libraries in /nix/store/hhhdqjk3la6zgrpnwvgkxq4g9qdqr6z6-npm-lockfile-fix-0.1.1
       > checking for references to /build/ in /nix/store/hhhdqjk3la6zgrpnwvgkxq4g9qdqr6z6-npm-lockfile-fix-0.1.1...
       > patching script interpreter paths in /nix/store/hhhdqjk3la6zgrpnwvgkxq4g9qdqr6z6-npm-lockfile-fix-0.1.1
       > stripping (with command strip and flags -S -p) in /nix/store/hhhdqjk3la6zgrpnwvgkxq4g9qdqr6z6-npm-lockfile-fix-0.1.1/lib /nix/store/hhhdqjk3la6zgrpnwvgkxq4g9qdqr6z6-npm-lockfile-fix-0.1.1/bin
       > Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
       > wrapping `/nix/store/hhhdqjk3la6zgrpnwvgkxq4g9qdqr6z6-npm-lockfile-fix-0.1.1/bin/npm-lockfile-fix'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > The 'npm-lockfile-fix' derivation has version '0.1.1' but .dist-info/METADATA specifies version '0.1.0'.
       > This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
       > Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context

_No response_

### System metadata

master 8c262db27d75405fa35f344d7142d1cd13a4a7cd

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/607754
