From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-lockfile-fix: fix Python metadata version mismatch
Date: Sat, 26 Dec 2026 18:28:13 +0000
Message-ID: <607248.c8100211377@nixpkgs.nixlore.dev>
In-Reply-To: <607248@nixpkgs.nixlore.dev>
References: <607248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607248#issuecomment-8100211377
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607248 --tests`
Commit: `c626f2956891655667ce3f999e169113dfca42f4`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- pandoc-drawio-filter
- pandoc-drawio-filter.tests.example-doc

  ✅ 4 packages built:

- npm-lockfile-fix
- drawio
- drawio-headless
- python314Packages.mkdocs-drawio-exporter

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- pandoc-drawio-filter
- pandoc-drawio-filter.tests.example-doc

  ✅ 4 packages built:

- npm-lockfile-fix
- drawio
- drawio-headless
- python314Packages.mkdocs-drawio-exporter

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- pandoc-drawio-filter
- pandoc-drawio-filter.tests.example-doc

  ✅ 4 packages built:

- npm-lockfile-fix
- drawio
- drawio-headless
- python314Packages.mkdocs-drawio-exporter

---

pandoc-drawio-filter
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/kbbhzas6hh6yqx6vgjr1qrj0k2k2vd0s-pandoc-drawio-filter-1.1/bin/pandoc-drawio&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;pandoc-drawio-filter&#x27; derivation has version &#x27;1.1&#x27; but .dist-info/METADATA specifies version &#x27;1.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---

pandoc-drawio-filter
<pre>Rewriting #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/bin/python3.14 to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
wrapping `/nix/store/n8ggdm1cyzjyx7hghr7ygzw7ilmnj4fl-pandoc-drawio-filter-1.1/bin/pandoc-drawio&#x27;...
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
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pandoc-drawio-filter&#x27; derivation has version &#x27;1.1&#x27; but .dist-info/METADATA specifies version &#x27;1.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---

pandoc-drawio-filter
<pre>Rewriting #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14 to #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11
wrapping `/nix/store/5kv771wbynis50s8rs5b7yjgnwqv3ak5-pandoc-drawio-filter-1.1/bin/pandoc-drawio&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;pandoc-drawio-filter&#x27; derivation has version &#x27;1.1&#x27; but .dist-info/METADATA specifies version &#x27;1.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
