From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.litestar: 2.21.1 -> 2.23.0
Date: Thu, 31 Dec 2026 02:49:40 +0000
Message-ID: <522435.c8242250844@nixpkgs.nixlore.dev>
In-Reply-To: <522435@nixpkgs.nixlore.dev>
References: <522435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522435#issuecomment-8242250844
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522435`
Commit: `8b79fc1499cfe5669b2cff1392431433fd40af71`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 11 packages failed to build:

- maigret
- mkchromecast
- flexget
- music-assistant
- play-with-mpv
- svp
- szurubooru.server
- tplay
- tinymediamanager
- vidcutter
- user-scanner

  ✅ 175 packages built:

- beanprice
- ani-cli
- gtk-pipe-viewer
- clapper-enhancers
- garmindb
- haruna
- bandcampsync
- garmin-grafana
- headlines
- hypnotix
- invidtui
- bambuddy
- fava-investor (python314Packages.fava-investor)
- clapper
- gpodder
- jellyfin-tui
- jftui
- home-assistant-custom-components.garmin_connect
- kdePackages.audiotube
- kage
- cgt-calc
- cplay-ng
- gallery-dl
- catt
- kodiPackages.sendtokodi
- kdePackages.plasmatube
- ff2mpv-go
- klipperscreen
- linux-wallpaperengine
- litestar (python314Packages.litestar)
- kopuz
- losange
- kdePackages.kalarm
- home-assistant-custom-components.flightradar24
- auto-editor
- kodi-cli
- jellytui
- cliamp
- moodle-dl
- monophony
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- ff2mpv
- bilibili-tui
- memento
- mpvScripts.mpv-playlistmanager
- mpvpaper
- mov-cli
- minitube
- mpv
- mpc-qt
- mpv-handler
- lollypop
- dispatcharr
- castero
- komikku
- cine
- delfin
- gonic
- mealie
- liquidsoap
- driftmusic
- home-assistant-custom-components.waste_collection_schedule
- dmlive
- celluloid
- aurral
- bluebubbles
- hydrus
- irori
- curseradio
- cai
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-security
- netbox (netbox_4_7)
- jellyfin-mpv-shim
- kikoplay
- netboxPlugins.netbox-cable-labels
- nogon
- parabolic
- parrot
- persepolis
- photoqt
- media-downloader
- pipe-viewer
- pinchflat-ngx
- plex-mpv-shim
- previewqt
- netboxPlugins.netbox-lifecycle
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.beets-ytimport
- python314Packages.curl-cffi
- python314Packages.datastar-py
- pipeline
- python314Packages.flightradarapi
- python314Packages.garminconnect
- python314Packages.ha-garmin
- python314Packages.httpx-curl-cffi
- python314Packages.python-mpv-jsonipc
- python314Packages.pywaze
- python314Packages.mpv
- python314Packages.shopify-spy
- python314Packages.soundcloud-v2
- python314Packages.spotapi
- python314Packages.spotipyfree
- python314Packages.qiskit-finance
- gophertube
- python314Packages.weaviate-client
- python314Packages.withings-sync
- python314Packages.yark
- python314Packages.yfinance
- yt-dlp (python314Packages.yt-dlp)
- yt-dlp-light (python314Packages.yt-dlp-light)
- python314Packages.tubeup
- pytr
- irori-unwrapped
- netboxPlugins.netbox-plugin-prometheus-sd
- qtgreet
- radio-cli
- radioboat
- scdl
- qimgv
- radiance-vj
- python315Packages.python-mpv-jsonipc
- shopify-spy
- somafm-cli
- spotdl
- stremio-linux-shell
- switchfin
- owocr
- tartube
- netboxPlugins.netbox-fms
- simple-live-app
- sharedown
- tuba
- varia
- video-downloader
- searxng
- wtwitch
- yewtube
- yoinks
- youtube-tui
- ytcc
- ytdl-sub
- ytfzf
- ytmdl
- ytui-music
- ytdownloader
- vrcvideocacher
- tests.home-assistant-components.waze_travel_time
- tests.home-assistant-components.media_extractor
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-diode
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-config-backup
- python314Packages.cross-web
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-notices
- python314Packages.strawberry-graphql
- netboxPlugins.netbox-inventory
- python314Packages.strawberry-graphql-django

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

music-assistant
<pre>    auth = BasicAuth(str(username), str(password))

tests/providers/alexa/test_echo_position.py::test_playback_state_request_uses_the_skill_api
  /build/source/tests/providers/alexa/test_echo_position.py:212: DeprecationWarning: BasicAuth is deprecated and will be removed in aiohttp 4.0; use aiohttp.encode_basic_auth() with headers={&#x27;Authorization&#x27;: ...} instead
    assert kwargs[&quot;auth&quot;] == aiohttp.BasicAuth(&quot;user&quot;, &quot;secret&quot;)

tests/controllers/config/test_filesystem_consolidation.py::test_a_source_converts_and_mounts_in_a_start_under_a_supervisor
  /build/source/music_assistant/helpers/webserver.py:165: DeprecationWarning: Changing state of started or joined application is deprecated
    self._webapp[&quot;ingress_site&quot;] = ingress_tcp_site_params

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
53 snapshots passed.
=========================== short test summary info ============================
FAILED tests/controllers/players/test_merge.py::test_merge_takes_legacy_ids[absorbed] - tests.scenarios.harness.ScenarioError: The loop did not get quiet in 5.0 s:...
FAILED tests/scenarios/test_group_power_on.py::test_a_command_on_a_member_reaches_the_start_of_the_group_that_owns_its_playback[power off] - tests.scenarios.harness.ScenarioError: The loop did not get quiet in 5.0 s:...
FAILED tests/scenarios/test_announcements.py::test_a_universal_group_stops_for_an_announcement_to_its_only_member_that_plays - tests.scenarios.harness.ScenarioError: The loop did not get quiet in 5.0 s:...
FAILED tests/scenarios/test_group_power_on.py::test_a_start_of_a_group_that_plays_waits_for_its_members[play media-fixed sync group] - tests.scenarios.harness.ScenarioError: The loop did not get quiet in 5.0 s:...
FAILED tests/scenarios/test_group_power_on.py::test_media_that_plays_by_default_switches_its_power_control_on[group with a switched-off member] - tests.scenarios.harness.ScenarioError: The loop did not get quiet in 5.0 s:...
==== 5 failed, 35978 passed, 36 skipped, 18 warnings in 1490.98s (0:24:50) =====</pre>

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

  thread &#x27;main&#x27; (3143) panicked at /build/tplay-0.10.0-vendor/source-registry-0/ffmpeg-sys-next-9.0.0/build.rs:1871:10:
  Unable to generate bindings: ClangDiagnostic(&quot;/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;\n/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;\n/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;\n&quot;)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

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
