From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coolname: 2.2.0 -> 5.0.0
Date: Wed, 30 Dec 2026 18:16:28 +0000
Message-ID: <609512.c8230292232@nixpkgs.nixlore.dev>
In-Reply-To: <609512@nixpkgs.nixlore.dev>
References: <609512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609512#issuecomment-8230292232
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609512`
Commit: `ac1d612046d5269d8d2fabbff9eb408b5074a7a1`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- prefect (python314Packages.prefect)

  ✅ 2 packages built:

- python314Packages.coolname
- python315Packages.coolname

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- prefect (python314Packages.prefect)

  ✅ 2 packages built:

- python314Packages.coolname
- python315Packages.coolname

---

prefect
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /build/source is not in a Git repository
Successfully built prefect-3.9.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/prefect-3.9.5...OK
Repacking wheel as ./prefect-3.9.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>

---

prefect
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /nix/var/nix/builds/nix-44253-4277123774/source is not in a Git repository
Successfully built prefect-3.9.5-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-44253-4277123774/source/dist /nix/var/nix/builds/nix-44253-4277123774/source
Unpacking to: unpacked/prefect-3.9.5...OK
Repacking wheel as ./prefect-3.9.5-py3-none-any.whl...OK
/nix/var/nix/builds/nix-44253-4277123774/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>
