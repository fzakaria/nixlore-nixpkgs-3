From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools: fix build with protobuf 37
Date: Tue, 29 Dec 2026 18:05:23 +0000
Message-ID: <607341.c8195010030@nixpkgs.nixlore.dev>
In-Reply-To: <607341@nixpkgs.nixlore.dev>
References: <607341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607341#issuecomment-8195010030
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607341`
Commit: `4dc98e5eddb711e01abeea26c52b5406bc8afa62`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- librelane

  ✅ 5 packages built:

- or-tools
- python314Packages.ortools
- slothy
- python314Packages.slothy
- openroad

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- librelane

  ✅ 5 packages built:

- or-tools
- openroad
- python314Packages.ortools
- slothy
- python314Packages.slothy

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- openroad
- librelane

  ✅ 4 packages built:

- or-tools
- python314Packages.ortools
- python314Packages.slothy
- slothy

---

librelane
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built librelane-3.0.17-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/librelane-3.0.17...OK
Repacking wheel as ./librelane-3.0.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for librelane-3.0.17-py3-none-any.whl
  - deprecated&lt;2,&gt;=1.2.10 not satisfied by version 3.0.1</pre>

---

librelane
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built librelane-3.0.17-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/librelane-3.0.17...OK
Repacking wheel as ./librelane-3.0.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for librelane-3.0.17-py3-none-any.whl
  - deprecated&lt;2,&gt;=1.2.10 not satisfied by version 3.0.1</pre>
