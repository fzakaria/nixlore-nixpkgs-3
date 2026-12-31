From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waypaper: 2.8 -> 2.9
Date: Thu, 31 Dec 2026 18:29:04 +0000
Message-ID: <609915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609915
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
waypaper> Successfully built waypaper-2.7-py3-none-any.whl
waypaper> Finished creating a wheel...
waypaper> Finished executing pypaBuildPhase
waypaper> Running phase: pythonRuntimeDepsCheckHook
waypaper> Executing pythonRuntimeDepsCheck
waypaper> Checking runtime dependencies for waypaper-2.7-py3-none-any.whl
waypaper> Finished executing pythonRuntimeDepsCheck
waypaper> Running phase: glibPreInstallPhase
waypaper> Running phase: glibPreInstallPhase
waypaper> Running phase: installPhase
waypaper> Executing pypaInstallPhase
waypaper> Successfully installed waypaper-2.7-py3-none-any.whl
waypaper> Finished executing pypaInstallPhase
waypaper> Running phase: pythonOutputDistPhase
waypaper> Executing pythonOutputDistPhase
waypaper> Finished executing pythonOutputDistPhase
waypaper> Running phase: gappsWrapperArgsHook
waypaper> Running phase: dropIconThemeCache
waypaper> Running phase: dropIconThemeCache
waypaper> Running phase: fixupPhase
waypaper> shrinking RPATHs of ELF executables and libraries in /nix/store/fn949khi1wbj9n6f47gxsky4azdjls6w-waypaper-2.8-dist
waypaper> checking for references to /build/ in /nix/store/fn949khi1wbj9n6f47gxsky4azdjls6w-waypaper-2.8-dist...
waypaper> patching script interpreter paths in /nix/store/fn949khi1wbj9n6f47gxsky4azdjls6w-waypaper-2.8-dist
waypaper> shrinking RPATHs of ELF executables and libraries in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8
waypaper> checking for references to /build/ in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8...
waypaper> gzipping man pages under /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/share/man/
waypaper> patching script interpreter paths in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8
waypaper> stripping (with command strip and flags -S -p) in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/lib /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/bin
waypaper> Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
waypaper> wrapping `/nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/bin/waypaper'...
waypaper> Executing pythonRemoveTestsDir
waypaper> Finished executing pythonRemoveTestsDir
waypaper> Running phase: pythonCatchConflictsPhase
waypaper> Running phase: pythonRemoveBinBytecodePhase
waypaper> Running phase: pythonImportsCheckPhase
waypaper> Executing pythonImportsCheckPhase
waypaper> Running phase: pythonMetadataCheckPhase
waypaper> Executing pythonMetadataCheckPhase
waypaper> The 'waypaper' derivation has version '2.8' but .dist-info/METADATA specifies version '2.7'.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609915
base-commit: 80ae90474f059d45cc8ac495d63e1d7dffeab514
