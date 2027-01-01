From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 26.10 -> 26.12
Date: Fri, 01 Jan 2027 02:21:11 +0000
Message-ID: <609797.r6580587229@nixpkgs.nixlore.dev>
In-Reply-To: <609797@nixpkgs.nixlore.dev>
References: <609797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609797#pullrequestreview-6580587229
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609797 --tests`
Commit: `93d5c6ff25eaaa3910ea91fbad64d6fc1d2f7350`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- flexget
- vidcutter

  ✅ 11 tests built:

- mpvScripts.autosub.tests.scriptName-is-valid
- readarr.tests.smoke-test
- lomiri.lomiri-gallery-app.tests.basic
- shoko.tests.shoko.default
- shoko.tests.shoko.withPlugins
- lomiri.lomiri-gallery-app.tests.format-gif
- lomiri.lomiri-gallery-app.tests.format-jpg
- lomiri.lomiri-gallery-app.tests.format-png
- lomiri.lomiri-gallery-app.tests.format-mp4
- lomiri.lomiri-gallery-app.tests.format-bmp
- lomiri.lomiri-gallery-app.tests.desktop-appinteractions

  ✅ 26 packages built:

- libmediainfo
- CuboCore.coreinfo
- filebot
- mediaelch (mediaelch-qt6)
- mediainfo
- aaxtomp3
- megacmd
- megasync
- mediaelch-qt5
- lomiri.lomiri-gallery-app
- python314Packages.knowit
- python314Packages.pymediainfo
- fzf-preview
- mediainfo-gui
- python315Packages.pymediainfo
- rapid-photo-downloader
- readarr
- python315Packages.knowit
- shoko
- mpvScripts.autosub
- svp
- ultrastar-manager
- ums
- python314Packages.subliminal
- upsies
- tinymediamanager

---

flexget
<pre>FAILED tests/api_tests/test_series_api.py::TestSeriesEpisodeReleaseAPI::test_release_get - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_schedule_api.py::TestNegativeBooleanSchedule::test_schedules_post - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_tasks_api.py::TestTaskAPI::test_delete_task - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_execute_api.py::TestExecuteMultipleTasks::test_execute_multiple_tasks - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_pending_list_api.py::TestPendingListAPI::test_pending_list_list_id - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_series_api.py::TestSeriesEpisodeReleaseAPI::test_release_put - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_schedule_api.py::TestNegativeBooleanSchedule::test_schedules_id_get - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_tasks_api.py::TestTaskQueue::test_task_queue - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_pending_list_api.py::TestPendingListAPI::test_pending_list_entries - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_failed_api.py::TestRetryFailedAPI::test_retry_failed_all - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_tasks_api.py::TestDisabledTasks::test_only_active_tasks_return - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_series_api.py::TestSeriesEpisodeReleaseAPI::test_release_delete - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_failed_api.py::TestRetryFailedAPI::test_retry_failed_by_id - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_trakt_lookup_api.py::TestTraktSeriesLookupAPI::test_trakt_series_lookup_no_params - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_series_api.py::TestSeriesForgetFlag::test_delete_series_with_forget_flag - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_failed_api.py::TestFailedPaginationAPI::test_failed_pagination - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_series_api.py::TestSeriesForgetFlag::test_delete_series_episode_with_forget_flag - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_series_api.py::TestSeriesForgetFlag::test_delete_series_release_with_forget_flag - RuntimeError: The session is unavailable because no secret key was set.  Se...
FAILED tests/api_tests/test_series_api.py::TestSeriesPagination::test_series_pagination - RuntimeError: The session is unavailable because no secret key was set.  Se...
=========== 168 failed, 1242 passed, 15 skipped in 77.38s (0:01:17) ============</pre>

vidcutter
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/86w720rbgbfwc0jbdqr898bc9jyybs41-vidcutter-6.0.5.3/bin/vidcutter&#x27;...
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

Both of the failures were also reported on Hydra before `libmediainfo` started to fail ([flexget](https://hydra.nixos.org/build/358940557), [vidcutter](https://hydra.nixos.org/build/358709725)). LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
