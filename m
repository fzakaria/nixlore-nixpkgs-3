From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] freeswitch: 1.11.1 -> 1.11.5, sofia_sip: 1.13.17 -> 1.13.20, spandsp3: 3.0.0 -> 3.1.1
Date: Fri, 18 Dec 2026 09:29:38 +0000
Message-ID: <604113.c7836308357@nixpkgs.nixlore.dev>
In-Reply-To: <604113@nixpkgs.nixlore.dev>
References: <604113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604113#issuecomment-7836308357
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604113`
Commit: `b905dbc8cb4c87ca8d90c5f3d3be85359c3f1402`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- ghost
- python313Packages.pex-entysec
- python314Packages.pex-entysec

  ✅ 28 packages built:

- baresip
- airgorah
- compactor
- dbmonster
- freeswitch
- hfinger
- janus-gateway
- osmo-sip-connector
- ostinato
- python313Packages.dissect-cobaltstrike
- python313Packages.manuf
- python313Packages.pyshark
- python313Packages.python-roborock
- python313Packages.ustreamer
- calls
- python314Packages.dissect-cobaltstrike
- python314Packages.pyshark
- python314Packages.manuf
- ustreamer (python314Packages.ustreamer)
- python314Packages.python-roborock
- sofia_sip
- spandsp3
- termshark
- qtwirediff
- tshark (wireshark-cli)
- wifite2
- wireshark
- tests.home-assistant-components.roborock

---

python313Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/rkhj0m98ji57g0vg30wa1asshyaa13ja-python3.13-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/rkhj0m98ji57g0vg30wa1asshyaa13ja-python3.13-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/rkhj0m98ji57g0vg30wa1asshyaa13ja-python3.13-pex-entysec-1.0.0-unstable-2024-10-13/lib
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

python314Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/rqsvx46a7lriwj651vrmw9cvzx4nakkj-python3.14-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/rqsvx46a7lriwj651vrmw9cvzx4nakkj-python3.14-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/rqsvx46a7lriwj651vrmw9cvzx4nakkj-python3.14-pex-entysec-1.0.0-unstable-2024-10-13/lib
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
