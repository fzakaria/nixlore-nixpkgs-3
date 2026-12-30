From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qreactor: update and rename to qt-reactor 0.6.1
Date: Wed, 30 Dec 2026 01:46:42 +0000
Message-ID: <609126.c8206502258@nixpkgs.nixlore.dev>
In-Reply-To: <609126@nixpkgs.nixlore.dev>
References: <609126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609126#issuecomment-8206502258
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609126`
Commit: `999455265d945e4707e492a3bf3470f318bdc925`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- python314Packages.qreactor

  ❌ 2 packages failed to build:

- inkcut
- inkscape-extensions.inkcut

  ✅ 1 package built:

- python314Packages.qt-reactor

---

inkcut
<pre>checking for references to /build/ in /nix/store/7jvvhjgd2qap6byawzylfz51dbgmh27m-inkcut-2.1.8-dist...
patching script interpreter paths in /nix/store/7jvvhjgd2qap6byawzylfz51dbgmh27m-inkcut-2.1.8-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/9bq7zky3y591x8b27ikmiynp3ligyhr3-inkcut-2.1.8
checking for references to /build/ in /nix/store/9bq7zky3y591x8b27ikmiynp3ligyhr3-inkcut-2.1.8...
patching script interpreter paths in /nix/store/9bq7zky3y591x8b27ikmiynp3ligyhr3-inkcut-2.1.8
stripping (with command strip and flags -S -p) in /nix/store/9bq7zky3y591x8b27ikmiynp3ligyhr3-inkcut-2.1.8/lib /nix/store/9bq7zky3y591x8b27ikmiynp3ligyhr3-inkcut-2.1.8/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/9bq7zky3y591x8b27ikmiynp3ligyhr3-inkcut-2.1.8/bin/inkcut&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: inkcut inkcut.cli inkcut.console inkcut.core inkcut.device inkcut.job inkcut.joystick inkcut.monitor inkcut.preview
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;inkcut&#x27; derivation has version &#x27;2.1.8&#x27; but .dist-info/METADATA specifies version &#x27;2.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
