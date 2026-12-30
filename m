From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.litestar: 2.21.1 -> 2.23.0
Date: Wed, 30 Dec 2026 20:50:56 +0000
Message-ID: <522435.c8234285539@nixpkgs.nixlore.dev>
In-Reply-To: <522435@nixpkgs.nixlore.dev>
References: <522435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522435#issuecomment-8234285539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230205056.mz5v0a0O500EnV1fvSTuhBgg5A1SmY1AbdnYci0tJMY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522435`
Commit: `b2eb622ed835b395149d0ef0de7a85e0cc0c5d35`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 44 packages failed to build:

- maigret
- mkchromecast
- flexget
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netbox (netbox_4_7)
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- play-with-mpv
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-diode
- pinchflat-ngx
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-lifecycle
- python314Packages.cross-web
- netboxPlugins.netbox-peering-manager
- python314Packages.strawberry-graphql
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-plugin-prometheus-sd
- python314Packages.strawberry-graphql-django
- tplay
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-facts
- svp
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-qrcode
- szurubooru.server
- vidcutter
- tinymediamanager
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-rir-manager
- user-scanner
- netboxPlugins.netbox-security
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-contract

  ✅ 142 packages built:

- bandcampsync
- fava-investor (python314Packages.fava-investor)
- beanprice
- garmin-grafana
- garmindb
- bambuddy
- home-assistant-custom-components.flightradar24
- cgt-calc
- ani-cli
- cai
- hypnotix
- catt
- gallery-dl
- gpodder
- cliamp
- clapper-enhancers
- dmlive
- ff2mpv-go
- jftui
- home-assistant-custom-components.garmin_connect
- bilibili-tui
- ff2mpv
- curseradio
- kodi-cli
- jellyfin-tui
- kodiPackages.sendtokodi
- jellytui
- kage
- linux-wallpaperengine
- gophertube
- litestar (python314Packages.litestar)
- losange
- clapper
- castero
- klipperscreen
- celluloid
- driftmusic
- memento
- gonic
- kopuz
- moodle-dl
- media-downloader
- monophony
- mpc-qt
- mpv
- minitube
- mpvScripts.mpv-playlistmanager
- mpv-handler
- mpvpaper
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- jellyfin-mpv-shim
- delfin
- home-assistant-custom-components.waste_collection_schedule
- kikoplay
- mov-cli
- komikku
- auto-editor
- kdePackages.audiotube
- aurral
- cplay-ng
- gtk-pipe-viewer
- headlines
- haruna
- cine
- lollypop
- kdePackages.kalarm
- dispatcharr
- liquidsoap
- mealie
- bluebubbles
- hydrus
- nogon
- parabolic
- parrot
- pipe-viewer
- plex-mpv-shim
- persepolis
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.curl-cffi
- photoqt
- python314Packages.flightradarapi
- python314Packages.ha-garmin
- python314Packages.garminconnect
- python314Packages.httpx-curl-cffi
- python314Packages.python-mpv-jsonipc
- python314Packages.pywaze
- python314Packages.datastar-py
- python314Packages.soundcloud-v2
- python314Packages.shopify-spy
- python314Packages.spotapi
- python314Packages.spotipyfree
- invidtui
- python314Packages.mpv
- python314Packages.yark
- python314Packages.withings-sync
- yt-dlp (python314Packages.yt-dlp)
- yt-dlp-light (python314Packages.yt-dlp-light)
- python314Packages.yfinance
- pytr
- radiance-vj
- radio-cli
- pipeline
- radioboat
- scdl
- previewqt
- shopify-spy
- somafm-cli
- python314Packages.weaviate-client
- python314Packages.tubeup
- switchfin
- python315Packages.python-mpv-jsonipc
- stremio-linux-shell
- python314Packages.qiskit-finance
- qtgreet
- varia
- video-downloader
- python314Packages.beets-ytimport
- qimgv
- kdePackages.plasmatube
- wtwitch
- yoinks
- youtube-tui
- spotdl
- ytcc
- yewtube
- ytdl-sub
- ytui-music
- ytmdl
- tuba
- vrcvideocacher
- tartube
- ytfzf
- ytdownloader
- music-assistant
- irori-unwrapped
- sharedown
- irori
- searxng
- simple-live-app
- tests.home-assistant-components.waze_travel_time
- tests.home-assistant-components.media_extractor
- owocr

---

Error logs: `x86_64-linux`

mkchromecast
<pre>patching script interpreter paths in /nix/store/h1z5fk64kr58bp6i0x36g675k93d9prb-mkchromecast-unstable-2025-12-21
stripping (with command strip and flags -S -p) in /nix/store/h1z5fk64kr58bp6i0x36g675k93d9prb-mkchromecast-unstable-2025-12-21/lib /nix/store/h1z5fk64kr58bp6i0x36g675k93d9prb-mkchromecast-unstable-2025-12-21/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/h1z5fk64kr58bp6i0x36g675k93d9prb-mkchromecast-unstable-2025-12-21/bin/mkchromecast&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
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
No package metadata was found for mkchromecast-unstable
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.cross-web
<pre>                )
            else:
                raise ValueError(f&quot;Unknown style {style!r}&quot;)

        if ctx is not None:
            paths = &quot;,&quot;.join(sorted(ctx.paths))
            out = f&quot;[paths={paths!r}, handler={ctx.handler!r}&quot;
            if ctx.dependencies:
                out += f&quot;, dependencies={&#x27; -&gt; &#x27;.join(ctx.dependencies[::-1])!r}&quot;
            out += f&quot;] {msg}&quot;
            msg = out

&gt;       warnings.warn(msg, category=LitestarDeprecationWarning, stacklevel=stacklevel)
E       litestar.exceptions.base_exceptions.LitestarDeprecationWarning: [paths=&#x27;/request/{item_id:str}&#x27;, handler=&#x27;handler&#x27;] path parameter &#x27;item_id&#x27; declared using deprecated inferred style. Use &#x27;FromPath[&lt;type&gt;]&#x27; or &#x27;Annotated[&lt;type&gt;, PathParameter(...)]&#x27; instead

/nix/store/g55z5z6rhs10lmc50slr0gk3228b3qy1-python3.14-litestar-2.23.0/lib/python3.14/site-packages/litestar/_kwargs/kwargs_model.py:580: LitestarDeprecationWarning
=========================== short test summary info ============================
ERROR tests/testing/clients/test_http_clients.py::test_request_adapter_json[http_client_config6] - litestar.exceptions.base_exceptions.LitestarDeprecationWarning: [paths=&#x27;/request/{item_id:str}&#x27;, handler=&#x27;handler&#x27;] path parameter &#x27;item_id&#x27; declared using deprecated inferred style. Use &#x27;FromPath[&lt;type&gt;]&#x27; or &#x27;Annotated[&lt;type&gt;, PathParameter(...)]&#x27; instead
ERROR tests/testing/clients/test_http_clients.py::test_request_adapter_form_data[http_client_config6] - litestar.exceptions.base_exceptions.LitestarDeprecationWarning: [paths=&#x27;/request/{item_id:str}&#x27;, handler=&#x27;handler&#x27;] path parameter &#x27;item_id&#x27; declared using deprecated inferred style. Use &#x27;FromPath[&lt;type&gt;]&#x27; or &#x27;Annotated[&lt;type&gt;, PathParameter(...)]&#x27; instead
=================== 114 passed, 1 skipped, 2 errors in 3.91s ===================</pre>

tplay
<pre>  cargo:ffmpeg_8_1=true
  cargo:rustc-check-cfg=cfg(feature, values(&quot;ffmpeg_9_0&quot;))
  cargo:rustc-cfg=feature=&quot;ffmpeg_9_0&quot;
  cargo:ffmpeg_9_0=true
  cargo:rerun-if-changed=hwcontext_wrapper.h
  cargo:rerun-if-changed=hwcontext_stubs/vulkan/vulkan.h
  cargo:rerun-if-changed=hwcontext_stubs/VideoToolbox/VideoToolbox.h
  cargo:rerun-if-changed=hwcontext_stubs/va/va.h
  cargo:rerun-if-changed=hwcontext_stubs/mfxvideo.h
  cargo:rerun-if-changed=hwcontext_stubs/mfx/mfxvideo.h

  --- stderr
  /nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;
  /nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;
  /nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;

  thread &#x27;main&#x27; (3329) panicked at /build/tplay-0.10.0-vendor/source-registry-0/ffmpeg-sys-next-9.0.0/build.rs:1871:10:
  Unable to generate bindings: ClangDiagnostic(&quot;/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;\n/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;\n/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;\n&quot;)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

szurubooru.server
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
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
No package metadata was found for szurubooru-server
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

user-scanner
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/user_scanner/version.json&quot;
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
	flit_core&lt;4,&gt;=3.2
		wanted: &lt;4,&gt;=3.2
		found: 4.2.0</pre>
