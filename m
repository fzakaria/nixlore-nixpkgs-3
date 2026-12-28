From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.34.2 -> 3.35.0
Date: Mon, 28 Dec 2026 05:17:17 +0000
Message-ID: <606008.c8140048252@nixpkgs.nixlore.dev>
In-Reply-To: <606008@nixpkgs.nixlore.dev>
References: <606008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606008#issuecomment-8140048252
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606008`
Commit: `a36c47b349dedd834b8b52b301abfa4f0159718a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- crowbar

  ✅ 27 packages built:

- freerdp
- gtk-frdp
- medusa
- brutespray
- guacamole-server
- gnome-connections
- remmina
- weston
- xwayland-run
- zathura (zathuraPkgs.zathuraWrapper, zathura_mupdf)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- manga-cli
- zathuraPkgs.zathura_ps
- zathuraPkgs.zathura_pdf_poppler
- zathura_poppler
- gnome-remote-desktop
- kdePackages.krdp
- kdePackages.krdc
- gnome-control-center
- phosh
- phrog
- phosh-mobile-settings
- winboat
- x11docker

---

crowbar
<pre>stripping (with command strip and flags -S -p) in /nix/store/6phnmkiv3w8s0prh90q4ijksdh7k1chz-crowbar-4.2/lib /nix/store/6phnmkiv3w8s0prh90q4ijksdh7k1chz-crowbar-4.2/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/6phnmkiv3w8s0prh90q4ijksdh7k1chz-crowbar-4.2/bin/crowbar&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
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
The &#x27;crowbar&#x27; derivation has version &#x27;4.2&#x27; but .dist-info/METADATA specifies version &#x27;4.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
