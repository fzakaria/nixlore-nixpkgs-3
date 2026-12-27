From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytube: 16.2.1 -> 17.0.0
Date: Sun, 27 Dec 2026 19:34:24 +0000
Message-ID: <607404.c8128706404@nixpkgs.nixlore.dev>
In-Reply-To: <607404@nixpkgs.nixlore.dev>
References: <607404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607404#issuecomment-8128706404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607404`
Commit: `0787e5b017a2b698521332b55394092260ae1cf4`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)

  ✅ 3 packages built:

- python314Packages.pytube
- python315Packages.pytube
- open-webui

---

mopidy-ytmusic
<pre>checking for references to /build/ in /nix/store/6sxcmnix5dj5b6p658grvq230ifjd0pk-mopidy-ytmusic-0.3.9-dist...
patching script interpreter paths in /nix/store/6sxcmnix5dj5b6p658grvq230ifjd0pk-mopidy-ytmusic-0.3.9-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/30mam9z4y4rq9g0qpflp64zk7xr9bcl1-mopidy-ytmusic-0.3.9
checking for references to /build/ in /nix/store/30mam9z4y4rq9g0qpflp64zk7xr9bcl1-mopidy-ytmusic-0.3.9...
patching script interpreter paths in /nix/store/30mam9z4y4rq9g0qpflp64zk7xr9bcl1-mopidy-ytmusic-0.3.9
stripping (with command strip and flags -S -p) in /nix/store/30mam9z4y4rq9g0qpflp64zk7xr9bcl1-mopidy-ytmusic-0.3.9/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mopidy_ytmusic
/nix/store/30mam9z4y4rq9g0qpflp64zk7xr9bcl1-mopidy-ytmusic-0.3.9/lib/python3.14/site-packages/mopidy_ytmusic/__init__.py:4: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
  import pkg_resources
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;mopidy-ytmusic&#x27; derivation has version &#x27;0.3.9&#x27; but .dist-info/METADATA specifies version &#x27;0.3.8&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
