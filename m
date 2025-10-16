From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Thu, 16 Oct 2025 01:17:21 +0000
Message-ID: <421765.c3408800985@nixpkgs.nixlore.dev>
In-Reply-To: <421765@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#issuecomment-3408800985
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251016011721.dLueUVC-mMW71tsOwpDU2TakyUrBp8qei47vMvdY-mE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421765`
Commit: [`1e45e807152f0b2bd7c6822a9258cb11d092a4de`](https://github.com/NixOS/nixpkgs/commit/1e45e807152f0b2bd7c6822a9258cb11d092a4de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e45e807152f0b2bd7c6822a9258cb11d092a4de..pull/421765/head))
Merge: [`246cece7f8a2a94a6ce2427d03b10adc52e4364c`](https://github.com/NixOS/nixpkgs/commit/246cece7f8a2a94a6ce2427d03b10adc52e4364c)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18546248573

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.control
- python312Packages.control.dist
- python312Packages.slycot
- python312Packages.slycot.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.slycot
- python313Packages.slycot.dist

---

Error logs: `x86_64-linux`

python312Packages.slycot
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/65p8jpxpy47rllcvcsmwhmf3vsad9y8b-python3.12-slycot-0.6.0-dist
checking for references to /build/ in /nix/store/65p8jpxpy47rllcvcsmwhmf3vsad9y8b-python3.12-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/65p8jpxpy47rllcvcsmwhmf3vsad9y8b-python3.12-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

python313Packages.slycot
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/k0qyhxgv9li0imll6ia7maraqbwkkya1-python3.13-slycot-0.6.0-dist
checking for references to /build/ in /nix/store/k0qyhxgv9li0imll6ia7maraqbwkkya1-python3.13-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/k0qyhxgv9li0imll6ia7maraqbwkkya1-python3.13-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.control
- python312Packages.control.dist
- python312Packages.slycot
- python312Packages.slycot.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.slycot
- python313Packages.slycot.dist

---

Error logs: `aarch64-linux`

python312Packages.slycot
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/a2j886kikj1nyw6qyd5w5k8id0m4vg93-python3.12-slycot-0.6.0-dist
checking for references to /build/ in /nix/store/a2j886kikj1nyw6qyd5w5k8id0m4vg93-python3.12-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/a2j886kikj1nyw6qyd5w5k8id0m4vg93-python3.12-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

python313Packages.slycot
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/x4nj8lqznms9rgzw5b2pd97lv1n6qhn7-python3.13-slycot-0.6.0-dist
checking for references to /build/ in /nix/store/x4nj8lqznms9rgzw5b2pd97lv1n6qhn7-python3.13-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/x4nj8lqznms9rgzw5b2pd97lv1n6qhn7-python3.13-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.control
- python312Packages.control.dist
- python312Packages.slycot
- python312Packages.slycot.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.slycot
- python313Packages.slycot.dist

---

Error logs: `x86_64-darwin`

python312Packages.slycot
<pre>stripping (with command strip and flags -S) in  /nix/store/2q5xnc44dwcz9kmq3xp6vzyr3h56zwm3-python3.12-slycot-0.6.0/lib
checking for references to /nix/build/nix-45544-3837066782/ in /nix/store/78yfyisdx1slgwkc38gwlkppkf5vpabj-python3.12-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/78yfyisdx1slgwkc38gwlkppkf5vpabj-python3.12-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

python313Packages.slycot
<pre>stripping (with command strip and flags -S) in  /nix/store/mp8yiqvhx80j5yv723fmx4r4c99wpfdd-python3.13-slycot-0.6.0/lib
checking for references to /nix/build/nix-45544-3837066783/ in /nix/store/dl6pa7n2g2vxdxqwmmwbwkwsl0zfnm11-python3.13-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/dl6pa7n2g2vxdxqwmmwbwkwsl0zfnm11-python3.13-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.control
- python312Packages.control.dist
- python312Packages.slycot
- python312Packages.slycot.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.slycot
- python313Packages.slycot.dist

---

Error logs: `aarch64-darwin`

python312Packages.slycot
<pre>stripping (with command strip and flags -S) in  /nix/store/8yn8y11k2kw9k66qvzd2ygpd8hyf719j-python3.12-slycot-0.6.0/lib
checking for references to /nix/build/nix-6282-982646313/ in /nix/store/rrr3b4iyswmrmgfs4lsq7a6xc3b3kwk4-python3.12-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/rrr3b4iyswmrmgfs4lsq7a6xc3b3kwk4-python3.12-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>

python313Packages.slycot
<pre>stripping (with command strip and flags -S) in  /nix/store/875zcds06qqdxz30kx2pxz6j42grvl2k-python3.13-slycot-0.6.0/lib
checking for references to /nix/build/nix-6282-982646314/ in /nix/store/hah58gmwni70dyls9r6nrw6mbl4djpy6-python3.13-slycot-0.6.0-dist...
patching script interpreter paths in /nix/store/hah58gmwni70dyls9r6nrw6mbl4djpy6-python3.13-slycot-0.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slycot
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;doc/test_sphinxdocs.py&quot; does not match any paths. Aborting</pre>
