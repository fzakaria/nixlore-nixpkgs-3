From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.10 -> 4.6.11
Date: Sat, 02 Jan 2027 15:25:33 +0000
Message-ID: <610639.c8310127815@nixpkgs.nixlore.dev>
In-Reply-To: <610639@nixpkgs.nixlore.dev>
References: <610639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610639#issuecomment-8310127815
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610639`
Commit: `38e167d470fa0825204eb11399a89d1f67711400`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ghost
- python314Packages.pex-entysec

  :white_check_mark: 17 packages built:

- airgorah
- compactor
- dbmonster
- hfinger
- ostinato
- python314Packages.dissect-cobaltstrike
- python314Packages.manuf
- python314Packages.pyshark
- python314Packages.python-roborock
- python315Packages.manuf
- python315Packages.pyshark
- qtwirediff
- termshark
- tests.home-assistant-components.roborock
- tshark
- wifite2
- wireshark

---

python314Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/gcq6ymvby06r7vk1smdagyx8yanx1b25-python3.14-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/gcq6ymvby06r7vk1smdagyx8yanx1b25-python3.14-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/gcq6ymvby06r7vk1smdagyx8yanx1b25-python3.14-pex-entysec-1.0.0-unstable-2024-10-13/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pex
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for pex-entysec
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>
