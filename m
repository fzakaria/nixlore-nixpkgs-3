From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykeepass: fix tests with pyotp 2.12
Date: Sat, 26 Dec 2026 20:14:01 +0000
Message-ID: <607720.c8102265930@nixpkgs.nixlore.dev>
In-Reply-To: <607720@nixpkgs.nixlore.dev>
References: <607720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607720#issuecomment-8102265930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607720`
Commit: `70b802b1ff357dc568a9cc57551ad83bae1e06ac`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- keepwn

  ✅ 6 packages built:

- python314Packages.pykeepass
- python314Packages.bundlewrap-keepass
- passExtensions.pass-import
- gnome-secrets
- keepmenu
- qutebrowser

---

keepwn
<pre>checking for references to /build/ in /nix/store/df9hg4j2p2yhqmywg0sjr3bf90l5y8wi-keepwn-0.5-dist...
patching script interpreter paths in /nix/store/df9hg4j2p2yhqmywg0sjr3bf90l5y8wi-keepwn-0.5-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/ma912y95apn70dnm962xrs2gxjwwsk4g-keepwn-0.5
checking for references to /build/ in /nix/store/ma912y95apn70dnm962xrs2gxjwwsk4g-keepwn-0.5...
patching script interpreter paths in /nix/store/ma912y95apn70dnm962xrs2gxjwwsk4g-keepwn-0.5
stripping (with command strip and flags -S -p) in /nix/store/ma912y95apn70dnm962xrs2gxjwwsk4g-keepwn-0.5/lib /nix/store/ma912y95apn70dnm962xrs2gxjwwsk4g-keepwn-0.5/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/ma912y95apn70dnm962xrs2gxjwwsk4g-keepwn-0.5/bin/keepwn&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: keepwn
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;keepwn&#x27; derivation has version &#x27;0.5&#x27; but .dist-info/METADATA specifies version &#x27;0.4.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
