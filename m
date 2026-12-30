From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrl-cmakemodules: 2.4.0 -> 2.5.0
Date: Wed, 30 Dec 2026 00:23:25 +0000
Message-ID: <608945.r6553380586@nixpkgs.nixlore.dev>
In-Reply-To: <608945@nixpkgs.nixlore.dev>
References: <608945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608945#pullrequestreview-6553380586
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608945`
Commit: `0566f0ffb4b3c28f35624410fba4b6307563bf17`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python314Packages.qpsolvers

  ✅ 37 packages built:

- jrl-cmakemodules
- jrl-cmakemodules-scripts
- example-robot-data
- coal
- ndcurves
- proxsuite
- eiquadprog
- casadi
- python314Packages.casadi
- python314Packages.coal
- pinocchio
- python314Packages.eigenpy
- aligator
- python314Packages.example-robot-data
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- haskellPackages.casadi-bindings-internal
- python314Packages.aerosandbox
- python314Packages.proxsuite
- crocoddyl
- mim-solvers
- python314Packages.tsid
- python314Packages.pinocchio
- python315Packages.casadi
- python315Packages.coal
- python315Packages.eigenpy
- python315Packages.ndcurves
- python314Packages.neuralfoil
- toppra
- python315Packages.tsid
- tsid
- python314Packages.mim-solvers
- qgv
- python315Packages.pinocchio
- python315Packages.example-robot-data
- python314Packages.crocoddyl
- python314Packages.aligator

---

python314Packages.qpsolvers
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_utils.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14):
	flit_core&lt;4,&gt;=2
		wanted: &lt;4,&gt;=2
		found: 4.2.0</pre>

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
