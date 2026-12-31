From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.9.8 -> 2.9.10; rusty-v8: 150.4.0 -> 158.0.0
Date: Thu, 31 Dec 2026 13:11:59 +0000
Message-ID: <600794.c8254925237@nixpkgs.nixlore.dev>
In-Reply-To: <600794@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794#issuecomment-8254925237
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600794`
Commit: `386b6fe265cdc1da9390103157409172c87568c9`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- haskellPackages.cut-the-crap

  ❌ 10 packages failed to build:

- driftmusic
- play-with-mpv
- mkchromecast
- tplay
- aurral
- szurubooru.server
- vidcutter
- irori-unwrapped
- music-assistant
- irori

  ✅ 129 packages built:

- deno
- era
- gleam
- cine
- jellyfin-mpv-shim
- ff2mpv-go
- jellyfin-tui
- catt
- jftui
- ani-cli
- gallery-dl
- gpodder
- dmlive
- cplay-ng
- kodi-cli
- kodiPackages.sendtokodi
- klipperscreen
- gonic
- linux-wallpaperengine
- jellytui
- losange
- kdePackages.audiotube
- gtk-pipe-viewer
- kopuz
- media-downloader
- auto-editor
- celluloid
- memento
- minitube
- monophony
- moodle-dl
- clapper
- gophertube
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mpvpaper
- parrot
- parabolic
- invidtui
- mov-cli
- mpc-qt
- mpv
- castero
- delfin
- curseradio
- python314Packages.bgutil-ytdlp-pot-provider
- pipe-viewer
- ff2mpv
- python314Packages.python-mpv-jsonipc
- python314Packages.yark
- cliamp
- yt-dlp (python314Packages.yt-dlp)
- clapper-enhancers
- persepolis
- bluebubbles
- pinchflat-ngx
- python314Packages.mpv
- plex-mpv-shim
- pipeline
- radiance-vj
- qmplay2 (qmplay2-qt6)
- radio-cli
- radioboat
- headlines
- photoqt
- scdl
- hypnotix
- qmplay2-qt5
- somafm-cli
- qtgreet
- stremio-linux-shell
- lollypop
- kage
- python314Packages.tubeup
- qimgv
- previewqt
- python315Packages.python-mpv-jsonipc
- switchfin
- kdePackages.kalarm
- video-downloader
- varia
- svp
- tuba
- kikoplay
- spotdl
- python314Packages.beets-ytimport
- hydrus
- tinymediamanager
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-source-file
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-fuzzy
- quartoMinimal
- vimPlugins.ddc-source-around
- yoinks
- yewtube
- tartube
- ytcc
- wtwitch
- ytdl-sub
- ytui-music
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- kdePackages.plasmatube
- ytmdl
- vimPlugins.ddc-ui-pum
- youtube-tui
- haruna
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vrcvideocacher
- windmill
- vimPlugins.vim-pluto
- ytfzf
- ytdownloader
- sharedown
- liquidsoap
- mealie
- dispatcharr
- simple-live-app
- tests.home-assistant-components.media_extractor
- quarto
- python314Packages.otter-grader
- rstudioServerWrapper
- rstudio-server
- rstudio
- rstudioWrapper

---

Error logs: `x86_64-linux`

driftmusic
<pre>test cover::tests::removes_black_bars_above_and_below_the_art ... ok
test cover::tests::crops_letterboxed_art_to_a_square ... ok

failures:

---- ui::tests::open_playlist_renders stdout ----

thread &#x27;&lt;unnamed&gt;&#x27; (3223) panicked at /build/driftmusic-1.7.0-vendor/source-registry-0/souvlaki-0.9.3/src/platform/mpris/zbus.rs:100:22:
called `Result::unwrap()` on an `Err` value: Connection(Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }, Address { guid: None, transport: Unix(Unix { path: File(&quot;/run/user/1000/bus&quot;) }) })

thread &#x27;ui::tests::open_playlist_renders&#x27; (3200) panicked at src/ui.rs:2395:9:
assertion failed: text(&amp;term).contains(&quot;This playlist is empty&quot;)

failures:
    ui::tests::open_playlist_renders

test result: FAILED. 82 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.32s

error: test failed, to rerun pass `--bin drift`</pre>

mkchromecast
<pre>patching script interpreter paths in /nix/store/lx771h7j8v1v346ih3q6cy10ilyvak6h-mkchromecast-unstable-2025-12-21
stripping (with command strip and flags -S -p) in /nix/store/lx771h7j8v1v346ih3q6cy10ilyvak6h-mkchromecast-unstable-2025-12-21/lib /nix/store/lx771h7j8v1v346ih3q6cy10ilyvak6h-mkchromecast-unstable-2025-12-21/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/lx771h7j8v1v346ih3q6cy10ilyvak6h-mkchromecast-unstable-2025-12-21/bin/mkchromecast&#x27;...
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

  thread &#x27;main&#x27; (4053) panicked at /build/tplay-0.10.0-vendor/source-registry-0/ffmpeg-sys-next-9.0.0/build.rs:1871:10:
  Unable to generate bindings: ClangDiagnostic(&quot;/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;\n/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;\n/nix/store/a1jy4rlpwl01aqj3p4b5pzk8vspv66vh-ffmpeg-headless-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;\n&quot;)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

aurral
<pre>Expected: &quot;Stale file handle&quot;
Received: &quot;EMFILE: too many open files, watch &#x27;/build/aurral-test-run-9quh7N/aurral-watch-throwing-aBI7LW&#x27;&quot;

 ❯ .tests/library/library-watch-process.test.ts:259:12
    257|       watcher.once(&quot;error&quot;, resolve),
    258|     );
    259|     assert.equal(error.message, &quot;Stale file handle&quot;);
       |            ^
    260|     assert.equal(error.code, &quot;ESTALE&quot;);
    261|   },

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[4/4]⎯

 Test Files  2 failed | 442 passed (444)
      Tests  4 failed | 3356 passed (3360)
   Start at  00:47:31
   Duration  1039.83s (tests 58%, import 34%, transform 7%, setup 1%)

[ELIFECYCLE] Test failed. See above for more details.</pre>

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

vidcutter
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/vmp3wbxl7y8fhcdbf0a5m2g20shhm599-vidcutter-6.0.5.3/bin/vidcutter&#x27;...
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
The &#x27;vidcutter&#x27; derivation has version &#x27;6.0.5.3&#x27; but .dist-info/METADATA specifies version &#x27;6.0.5.2&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

irori-unwrapped
<pre>        PASS [   7.196s] irori-settings ui_tests::windows_graphics_preference_is_stored_per_game
        PASS [   2.290s] irori-xbox install::update::throughput_tests::streaming_update_pipeline_pause_keeps_lookahead_out_of_progress_and_resume_checkpoint
        PASS [   2.554s] irori-xbox install::update::throughput_tests::streaming_update_pipeline_checkpoint_failure_is_not_retried
        PASS [  39.220s] irori-manage ui_tests::bios_folders_dialog_scrolls_to_the_last_console
        PASS [   5.744s] irori-sunshine cover::tests::covers_are_600_by_800_pngs_whatever_the_art
        PASS [   4.946s] irori-ui i18n::tests::own_catalogs_parse_and_match_english
        PASS [  54.715s] irori-bigpicture view::tests::the_splash_follows_the_launch_status
        PASS [  13.294s] irori-settings ui_tests::store_and_platform_specific_rows_follow_their_context
        PASS [  51.226s] irori-library i18n::tests::every_language_matches_english
        PASS [  12.842s] irori-settings ui_tests::unified_saves_backup_draws_all_tabs_routes_and_danger_zone
        SLOW [&gt; 30.000s] irori-settings controller_map::tests::wizard_test::calibration_wizard_walks_all_17_steps_blocks_duplicates_and_saves
        PASS [  53.082s] irori-manage emulators::tests::cores_and_custom_dialogs_scroll_vertically_to_the_bottom
        PASS [  23.991s] irori-settings ui_tests::settings_search_finds_every_section_with_keywords_and_accents
        PASS [  24.834s] irori-settings ui_tests::the_wallpapers_colours_follow_the_switch_and_the_file
        PASS [  57.500s] irori-manage i18n::tests::catalogs_parse_and_match_english
        PASS [  46.411s] irori-settings controller_map::tests::wizard_test::calibration_wizard_walks_all_17_steps_blocks_duplicates_and_saves
------------
     Summary [  79.189s] 5399 tests run: 5398 passed (19 slow), 1 failed, 19 skipped
        FAIL [   0.934s] irori-manage wine::tests::wine_prefixes_and_options_switch_prefix_mode_between_per_game_and_shared
error: test run failed</pre>

music-assistant
<pre>DEBUG    aiosendspin.server.server:server.py:1583 mDNS advertising server on port 0 with path /sendspin
=============================== warnings summary ===============================
tests/providers/alexa/test_echo_position.py: 16 warnings
  /build/source/music_assistant/providers/alexa/__init__.py:214: DeprecationWarning: BasicAuth is deprecated and will be removed in aiohttp 4.0; use aiohttp.encode_basic_auth() with headers={&#x27;Authorization&#x27;: ...} instead
    auth = BasicAuth(str(username), str(password))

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
FAILED tests/integration/test_no_change_resync.py::test_no_change_resync_is_hydration_free - AssertionError: assert 10 &lt;= 5
===== 1 failed, 35982 passed, 36 skipped, 18 warnings in 926.29s (0:15:26) =====</pre>

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- mpc-qt

  ❌ 5 packages failed to build:

- mkchromecast
- play-with-mpv
- switchfin
- szurubooru.server
- ytfzf

  ✅ 74 packages built:

- catt
- auto-editor
- cliamp
- ani-cli
- deno
- dmlive
- era
- curseradio
- ff2mpv-go
- gallery-dl
- ff2mpv
- gonic
- cplay-ng
- gophertube
- gleam
- gtk-pipe-viewer
- invidtui
- gpodder
- jellyfin-tui
- irori-unwrapped
- jftui
- kodi-cli
- kodiPackages.sendtokodi
- hydrus
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- jellytui
- pipe-viewer
- pinchflat-ngx
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.beets-ytimport
- python314Packages.tubeup
- python314Packages.yark
- yt-dlp (python314Packages.yt-dlp)
- mealie
- python315Packages.mpv
- quartoMinimal
- radio-cli
- radioboat
- quarto
- rstudio
- rstudioWrapper
- somafm-cli
- scdl
- spotdl
- video-downloader
- python314Packages.otter-grader
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-source-around
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.ddc-source-file
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- vimPlugins.ddc-ui-pum
- yewtube
- wtwitch
- ytcc
- yoinks
- youtube-tui
- ytdl-sub
- ytdownloader
- ytui-music
- ytmdl

---

Error logs: `aarch64-darwin`

mkchromecast
<pre>patching script interpreter paths in /nix/store/kgllzhjixpwfsqnqfinjiwpvhm2nviia-mkchromecast-unstable-2025-12-21
stripping (with command strip and flags -S) in /nix/store/kgllzhjixpwfsqnqfinjiwpvhm2nviia-mkchromecast-unstable-2025-12-21/lib /nix/store/kgllzhjixpwfsqnqfinjiwpvhm2nviia-mkchromecast-unstable-2025-12-21/bin
Rewriting #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14 to #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11
wrapping `/nix/store/kgllzhjixpwfsqnqfinjiwpvhm2nviia-mkchromecast-unstable-2025-12-21/bin/mkchromecast&#x27;...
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

switchfin
<pre>[  7%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-rasterize.c.o
[  8%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-surface.c.o
[  8%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-ft-math.c.o
[  9%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-ft-raster.c.o
[  9%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-ft-stroker.c.o
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:82: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/Utils.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:166: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGStyle.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:138: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGNode.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:96: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGConfig.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:124: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGLayout.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:397: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 10%] Linking C static library libplutovg.a
[ 10%] Built target plutovg
make: *** [Makefile:136: all] Error 2</pre>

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
