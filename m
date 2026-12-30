From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: 0.25.0 -> 0.27.0
Date: Wed, 30 Dec 2026 22:30:34 +0000
Message-ID: <609309.c8236679659@nixpkgs.nixlore.dev>
In-Reply-To: <609309@nixpkgs.nixlore.dev>
References: <609309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609309#issuecomment-8236679659
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230223034.eJ5ioaUcP5gzkiMemDdGnHWNUThyLdk-BFUhN_FEquE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609309`
Commit: `58952580fa38e8bc91c6312bc98f55bff4da7e84`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- mautrix-googlechat
- mautrix-telegram
- openllm
- python314Packages.bentoml

  ❌ 67 packages failed to build:

- fritz-exporter
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- fittrackee
- kirocrew
- markitdown-mcp
- glitchtip
- hindsight-api-slim
- authentik
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netbox (netbox_4_7)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- aider-chat-with-browser
- prometheus-borgmatic-exporter
- netboxPlugins.netbox-diode
- prometheus-deluge-exporter
- netboxPlugins.netbox-cable-labels
- prefect (python314Packages.prefect)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-interface-synchronization
- python314Packages.batchspawner
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-reorder-rack
- aider-chat-full
- python314Packages.django-rq
- python314Packages.django-tasks
- netboxPlugins.netbox-facts
- python314Packages.codecarbon
- netboxPlugins.netbox-security
- peering-manager
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-peering-manager
- python314Packages.karton-dashboard
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd
- python314Packages.modelsearch
- python314Packages.nglview
- netboxPlugins.netbox-notices
- python314Packages.jupysql
- python314Packages.pytest-notebook
- python314Packages.otcextensions
- python314Packages.pytorch-bench
- python314Packages.mmengine
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-secrets
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-modeladmin
- spoolman
- netboxPlugins.netbox-routing
- wolfram-notebook
- python314Packages.wagtail-localize
- python314Packages.torchrl
- scap-security-guide
- python314Packages.mmcv

  ✅ 221 packages built:

- dmarc-metrics-exporter
- knot-resolver-manager_6
- glances
- aclpubcheck
- gitingest (python314Packages.gitingest)
- liberaforms
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- gtg
- calendar-cli
- datadog-process-agent
- matrix-synapse-plugins.synapse-http-antispam
- canaille
- matrix-synapse-unwrapped
- mktxp
- kaggle (python314Packages.kaggle)
- mqtt-exporter
- datadog-agent
- nbqa
- jupyter
- markitdown (python314Packages.markitdown)
- clockenstein
- flaresolverr
- errands
- litellm
- cgt-calc
- mlflow-server
- jupyter-all
- mcp-nixos
- docling-serve (python314Packages.docling-serve)
- mcp-clickhouse
- minari (python314Packages.minari)
- crewai (python314Packages.crewai)
- libretranslate (python314Packages.libretranslate)
- ihaskell
- frigate
- adscan
- lasuite-docs
- onionprobe
- open-web-calendar
- pimsync
- plann
- prometheus-bitcoin-exporter
- prometheus-kea-exporter
- prometheus-mailman3-exporter
- prometheus-pve-exporter
- prometheus-rasdaemon-exporter
- prometheus-sabnzbd-exporter
- prometheus-restic-exporter
- pyrosimple
- python314Packages.aiohttp-openmetrics
- prometheus-knot-exporter
- python314Packages.ansible-kernel
- python314Packages.bqplot
- python314Packages.bqscales
- alpaca
- python314Packages.caldav
- python314Packages.bayesian-optimization
- prometheus-xmpp-alerts
- python314Packages.cometx
- python314Packages.django-prometheus
- python314Packages.array-record
- python314Packages.dockerspawner
- python314Packages.dramatiq
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-eager-broker
- python314Packages.euporie
- convertx
- python314Packages.ax-platform
- python314Packages.extra-streamlit-components
- python314Packages.finitude
- python314Packages.flask-dramatiq
- python314Packages.dm-sonnet
- python314Packages.flax
- python314Packages.flowjax
- python314Packages.distrax
- python314Packages.grain
- python314Packages.guidance-stitch
- python314Packages.experiment-utilities
- python314Packages.coffea
- python314Packages.ipylab
- python314Packages.ipycanvas
- python314Packages.ipympl
- python314Packages.ipytablewidgets
- python314Packages.flower
- python314Packages.jupyter
- python314Packages.jupyter-book
- python314Packages.jupyter-contrib-core
- python314Packages.jupyter-lsp
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.jupyter-server
- python314Packages.jupyter-server-fileid
- python314Packages.jupyter-server-mathjax
- python314Packages.fastjet
- python314Packages.jupyter-themes
- python314Packages.jupyterhub
- python314Packages.coiled
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterlab
- python314Packages.gymnasium
- python314Packages.jupyterlab-execute-time
- python314Packages.jupyterlab-git-core
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-server
- python314Packages.jupyterlab-vim
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupytext
- python314Packages.jupyterlite-sphinx
- python314Packages.keras
- pdf-mcp
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupysql-plugin
- powerview
- python314Packages.cleanlab
- python314Packages.mlcroissant
- python314Packages.bambi
- python314Packages.mtcnn
- python314Packages.mpltoolbox
- python314Packages.ale-py
- python314Packages.nbdime
- python314Packages.nbclassic
- python314Packages.mlflow
- python314Packages.notebook
- python314Packages.notebook-shim
- python314Packages.notedown
- python314Packages.nikola
- python314Packages.mujoco-warp
- python314Packages.docling-jobkit
- python314Packages.opentelemetry-exporter-prometheus
- python314Packages.lerobot
- python314Packages.orbax-checkpoint
- python314Packages.orbax-export
- python314Packages.clu
- python314Packages.oauthenticator
- python314Packages.edward
- python314Packages.periodiq
- python314Packages.layoutparser
- python314Packages.nix-kernel
- python314Packages.powerapi
- python314Packages.oslo-metrics
- python314Packages.prometheus-async
- python314Packages.prometheus-client
- python314Packages.prometheus-flask-exporter
- python314Packages.prometheus-fastapi-instrumentator
- python314Packages.pydeck
- python314Packages.py-air-control-exporter
- python314Packages.pydocket
- python314Packages.pythonkuma
- python314Packages.pythreejs
- python314Packages.ipydatagrid
- python314Packages.qgrid
- python314Packages.mujoco-mjx
- python314Packages.rlax
- python314Packages.sagemaker-mlflow
- python314Packages.oryx
- python314Packages.shimmy
- rucio (python314Packages.rucio)
- python314Packages.skops
- python314Packages.st-pages
- streamlit (python314Packages.streamlit)
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.mkdocs-jupyter
- sphinx-gallery (python314Packages.sphinx-gallery)
- python314Packages.tianshou
- python314Packages.retina-face
- python314Packages.brax
- python314Packages.tsfresh
- python314Packages.etils
- python314Packages.uptime-kuma-monitor
- python314Packages.pettingzoo
- python314Packages.plopp
- python314Packages.optuna-dashboard
- python314Packages.vegafusion
- python314Packages.syne-tune
- python314Packages.streamlit-folium
- python314Packages.unstructured-inference
- python314Packages.waymax
- python314Packages.stable-baselines3
- python314Packages.vector
- python314Packages.deepface
- python314Packages.nutpie
- python314Packages.tensorflow-datasets
- python314Packages.botorch
- skypilot
- python314Packages.kserve
- python314Packages.pymoo
- python314Packages.jupyter-collaboration
- python314Packages.scippneutron
- smbcrawler
- python314Packages.torchtitan
- tocpdf
- xandikos
- python314Packages.skrl
- python314Packages.numpyro
- vllm (python314Packages.vllm)
- python314Packages.guidance
- python314Packages.otter-grader
- python314Packages.tensorflow-probability
- python314Packages.vega
- unstructured-api
- quarto
- paperless-ngx
- tests.home-assistant-components.prometheus
- rstudio-server
- tests.home-assistant-components.uptime_kuma
- python314Packages.pdfplumber
- python314Packages.evosax
- tests.home-assistant-components.caldav
- rstudioServerWrapper
- rstudio
- rstudioWrapper
- tandoor-recipes
- python314Packages.vmas
- sageWithDoc
- sage

---

Error logs: `x86_64-linux`

fritz-exporter
<pre>
=================================== FAILURES ===================================
_________ TestCheckSamples.test_unrenderable_samples_raise[labels2-1] __________

self = &lt;tests.test_robustness.TestCheckSamples object at 0x7ffff47503b0&gt;
labels = [5], value = 1

    @pytest.mark.parametrize((&quot;labels&quot;, &quot;value&quot;), [([&quot;x&quot;], &quot;1&quot;), ([&quot;x&quot;], None), ([5], 1)])
    def test_unrenderable_samples_raise(self, labels: list[Any], value: str | int | None) -&gt; None:
        family = GaugeMetricFamily(&quot;m&quot;, &quot;h&quot;, labels=[&quot;a&quot;])
        family.add_metric(labels, value)  # ty: ignore[invalid-argument-type]

&gt;       with pytest.raises(DataError, match=&quot;metric m:&quot;):
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE DataError

tests/test_robustness.py:722: Failed
=========================== short test summary info ============================
FAILED tests/test_robustness.py::TestCheckSamples::test_unrenderable_samples_raise[labels2-1] - Failed: DID NOT RAISE DataError
======================== 1 failed, 611 passed in 5.18s =========================</pre>

matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
<pre>checking for references to /build/ in /nix/store/cds7q841r8mxhdgv30vf16b2v2jcw0nr-python3.14-matrix-synapse-mjolnir-antispam-2.0.2...
patching script interpreter paths in /nix/store/cds7q841r8mxhdgv30vf16b2v2jcw0nr-python3.14-matrix-synapse-mjolnir-antispam-2.0.2
stripping (with command strip and flags -S -p) in /nix/store/cds7q841r8mxhdgv30vf16b2v2jcw0nr-python3.14-matrix-synapse-mjolnir-antispam-2.0.2/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mjolnir
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for matrix-synapse-mjolnir-antispam
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

matrix-synapse-plugins.matrix-synapse-shared-secret-auth
<pre>checking for references to /build/ in /nix/store/mlgr0xc3g9kdi8aw64wiq7yaa3j0jr50-python3.14-matrix-synapse-shared-secret-auth-2.0.3...
patching script interpreter paths in /nix/store/mlgr0xc3g9kdi8aw64wiq7yaa3j0jr50-python3.14-matrix-synapse-shared-secret-auth-2.0.3
stripping (with command strip and flags -S -p) in /nix/store/mlgr0xc3g9kdi8aw64wiq7yaa3j0jr50-python3.14-matrix-synapse-shared-secret-auth-2.0.3/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: shared_secret_authenticator
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for matrix-synapse-shared-secret-auth
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

matrix-synapse-plugins.matrix-synapse-s3-storage-provider
<pre>stripping (with command strip and flags -S -p) in /nix/store/53zyvx6mk4qk96d60kq3a1hsn7arj6xg-python3.14-matrix-synapse-s3-storage-provider-1.7.0/lib /nix/store/53zyvx6mk4qk96d60kq3a1hsn7arj6xg-python3.14-matrix-synapse-s3-storage-provider-1.7.0/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/53zyvx6mk4qk96d60kq3a1hsn7arj6xg-python3.14-matrix-synapse-s3-storage-provider-1.7.0/bin/s3_media_upload&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: s3_storage_provider
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for matrix-synapse-s3-storage-provider
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

fittrackee
<pre>            ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/ig9kidpyqa4q87vq6gslkq7hw03z0rpz-python3.14-sqlalchemy-2.1.10/lib/python3.14/site-packages/sqlalchemy/dialects/postgresql/psycopg.py:498: in import_dbapi
    import psycopg
E   ModuleNotFoundError: No module named &#x27;psycopg&#x27;
=========================== short test summary info ============================
ERROR fittrackee/tests/media/test_media_commands.py
ERROR fittrackee/tests/users/test_users_commands.py
ERROR fittrackee/tests/workouts/test_workouts_commands.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 10.53s ==============================
stopping postgresql
waiting for server to shut down....2026-12-30 19:55:55.659 UTC [2015] LOG:  received fast shutdown request
2026-12-30 19:55:55.661 UTC [2015] LOG:  aborting any active transactions
2026-12-30 19:55:55.664 UTC [2015] LOG:  background worker &quot;logical replication launcher&quot; (PID 2026) exited with exit code 1
2026-12-30 19:55:55.665 UTC [2019] LOG:  shutting down
2026-12-30 19:55:55.667 UTC [2019] LOG:  checkpoint starting: shutdown immediate
2026-12-30 19:55:55.854 UTC [2019] LOG:  checkpoint complete: wrote 1990 buffers (12.1%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.046 s, sync=0.132 s, total=0.190 s; sync files=328, longest=0.037 s, average=0.001 s; distance=14163 kB, estimate=14163 kB; lsn=0/254CFB0, redo lsn=0/254CFB0
2026-12-30 19:55:55.883 UTC [2015] LOG:  database system is shut down
 done
server stopped</pre>

kirocrew
<pre>        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
Successfully built kirocrew-0.12.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kirocrew-0.12.2...OK
Repacking wheel as ./kirocrew-0.12.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 45 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kirocrew-0.12.2-py3-none-any.whl
  - multidict&lt;7,&gt;=6.0 not satisfied by version 7.2.1</pre>

markitdown-mcp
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
Check whether the following modules can be imported: markitdown_mcp
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;markitdown-mcp&#x27; derivation has version &#x27;0.1.8&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1a7&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

hindsight-api-slim
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built hindsight_api_slim-1.3.0-py3-none-any.whl
Finished creating a wheel...
/build/source/hindsight-api-slim/dist /build/source/hindsight-api-slim
Unpacking to: unpacked/hindsight_api_slim-1.3.0...OK
Repacking wheel as ./hindsight_api_slim-1.3.0-py3-none-any.whl...OK
/build/source/hindsight-api-slim
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for hindsight_api_slim-1.3.0-py3-none-any.whl
  - sqlalchemy&lt;2.1,&gt;=2.0.44 not satisfied by version 2.1.10</pre>

aider-chat-with-browser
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
No package metadata was found for aider-chat-browser
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

prometheus-borgmatic-exporter
<pre>server = None
mock_run_command = &lt;MagicMock name=&#x27;run_command&#x27; id=&#x27;140737287427072&#x27;&gt;

    def test_metrics_endpoint(server, mock_run_command):
        http = requests.Session()
        response = http.get(&quot;http://localhost:9996/metrics&quot;)
        assert &quot;borg_total_backups&quot; in response.text
&gt;       assert (
            &#x27;borg_total_deduplicated_size{repository=&quot;/borg/backup-2&quot;} 2.1296544339e+010&#x27;
            in response.text
        )
E       assert &#x27;borg_total_deduplicated_size{repository=&quot;/borg/backup-2&quot;} 2.1296544339e+010&#x27; in &#x27;# HELP borg_total_backups Total number of Borg backups\n# TYPE borg_total_backups gauge\nborg_total_backups{repositor..._size{repository=&quot;/borg/backup-1&quot;} 8.07712494e+08\nborg_last_backup_size{repository=&quot;/borg/backup-2&quot;} 8.93501335e+08\n&#x27;
E        +  where &#x27;# HELP borg_total_backups Total number of Borg backups\n# TYPE borg_total_backups gauge\nborg_total_backups{repositor..._size{repository=&quot;/borg/backup-1&quot;} 8.07712494e+08\nborg_last_backup_size{repository=&quot;/borg/backup-2&quot;} 8.93501335e+08\n&#x27; = &lt;Response [200]&gt;.text

tests/test_http.py:44: AssertionError
---------------------------- Captured stderr setup -----------------------------
2026-12-30 19:54:50.576 | INFO     | src.http_server:start_http_server:67 - Started borgmatic-exporter at port=&#x27;9996&#x27;
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - assert &#x27;borg_total_deduplicated_size{repository=&quot;/borg/backup-2&quot;} 2.1296544...
================= 1 failed, 26 passed, 10 deselected in 1.16s ==================</pre>

prometheus-deluge-exporter
<pre>wrapping `/nix/store/5jx3wrwm0cwrrqb9p2ypqnil0w5xm8n3-deluge-exporter-2.4.1/bin/deluge-exporter&#x27;...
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
Check whether the following modules can be imported: deluge_exporter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;deluge-exporter&#x27; derivation has version &#x27;2.4.1&#x27; but .dist-info/METADATA specifies version &#x27;2.4.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

prefect
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>

python314Packages.batchspawner
<pre>/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:49: in run_old_style_hookwrapper
    res = yield
          ^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:629: in pytest_pycollect_makeitem_preprocess_async_fixtures
    _preprocess_async_fixtures(collector, _HOLDER)
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:251: in _preprocess_async_fixtures
    for fixtures in fixturemanager._arg2fixturedefs.values():
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;. Did you mean: &#x27;_arg2node2fixturedefs&#x27;?
=============================== warnings summary ===============================
../../nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
../../nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
  /nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14: DeprecationWarning: &#x27;asyncio.AbstractEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    from asyncio import AbstractEventLoop, AbstractEventLoopPolicy

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR batchspawner/tests/test_spawners.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 0.34s =========================</pre>

aider-chat-full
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
No package metadata was found for aider-chat-playwright-browser-help-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.django-rq
<pre>
tests/test_views.py: 12 warnings
tests/tests.py: 3 warnings
tests/test_django_rq_utils.py: 2 warnings
  /nix/store/f2q6470knrdcj62d11jmjwmggrsifikl-python3.14-rq-2.12/lib/python3.14/site-packages/rq/worker/worker_classes.py:63: DeprecationWarning: This process (pid=355) is multi-threaded, use of fork() may lead to deadlocks in the child.
    child_pid = os.fork()

tests/tests.py::QueuesTest::test_async
  /build/source/django_rq/queues.py:135: DeprecationWarning: The `async` keyword is deprecated. Use `is_async` instead
    warnings.warn(&#x27;The `async` keyword is deprecated. Use `is_async` instead&#x27;, DeprecationWarning)

tests/tests.py::QueuesTest::test_async
  /nix/store/f2q6470knrdcj62d11jmjwmggrsifikl-python3.14-rq-2.12/lib/python3.14/site-packages/rq/queue.py:218: DeprecationWarning: The `async` keyword is deprecated. Use `is_async` instead
    warnings.warn(&#x27;The `async` keyword is deprecated. Use `is_async` instead&#x27;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_prometheus_metrics.py::PrometheusTest::test_metrics_default - AssertionError: {&#x27;rq_jobs{queue=&quot;default&quot;,status=&quot;finished&quot;} 0.0&#x27;, &#x27;rq_jobs...
FAILED tests/test_prometheus_metrics.py::PrometheusTest::test_metrics_with_jobs - AssertionError: {&#x27;# HELP rq_working_seconds_total RQ total working time&#x27;, &#x27;...
==== 2 failed, 130 passed, 11 skipped, 3 deselected, 295 warnings in 21.28s ====</pre>

python314Packages.codecarbon
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR carbonserver/tests/api/container_test.py
ERROR carbonserver/tests/api/service/test_auth_context.py
ERROR carbonserver/tests/api/service/test_emission_service.py
ERROR carbonserver/tests/api/service/test_experiments_service.py
ERROR carbonserver/tests/api/service/test_organization_service.py
ERROR carbonserver/tests/api/service/test_project_service.py
ERROR carbonserver/tests/api/service/test_project_tokens_service.py
ERROR carbonserver/tests/api/service/test_run_service.py
ERROR carbonserver/tests/api/service/test_sign_up_service.py
ERROR carbonserver/tests/api/service/test_telemetry_service.py
ERROR carbonserver/tests/api/service/test_user_service.py
ERROR carbonserver/tests/api/usecase/experiment/test_project_global_sum_by_experiment_usecase.py
ERROR carbonserver/tests/api/usecase/organization/test_organization_detailed_sums.py
ERROR carbonserver/tests/api/usecase/project/test_project_detailed_sums.py
ERROR carbonserver/tests/api/usecase/run/test_experiment_sum_by_run_usecase.py
!!!!!!!!!!!!!!!!!!! Interrupted: 15 errors during collection !!!!!!!!!!!!!!!!!!!
======================== 3 warnings, 15 errors in 2.07s ========================</pre>

python314Packages.karton-dashboard
<pre>removing build/bdist.linux-x86_64/wheel
/build/source/dist /build/source
Unpacking to: unpacked/karton_dashboard-1.7.0...OK
Traceback (most recent call last):
  File &quot;&lt;frozen runpy&gt;&quot;, line 203, in _run_module_as_main
  File &quot;&lt;frozen runpy&gt;&quot;, line 88, in _run_code
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 25, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 21, in main
    sys.exit(cli_main())
             ~~~~~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 167, in main
    args.func(args)
    ~~~~~~~~~^^^^^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 22, in pack_f
    from .pack import pack
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/pack.py&quot;, line 9, in &lt;module&gt;
    from packaging.version import InvalidVersion, Version
ModuleNotFoundError: No module named &#x27;packaging&#x27;</pre>

python314Packages.nglview
<pre>tests/test_widget.py .s.................ssssssss..................       [100%]

=================================== FAILURES ===================================
_______________________ test_make_sure_versions_matched ________________________

    def test_make_sure_versions_matched():
        nglview_dir = Path(__file__).resolve().parent.parent / &#x27;nglview&#x27;

        # frontend and backend
        json_str = (nglview_dir / &quot;labextension/package.json&quot;).read_text()
&gt;       assert json.loads(json_str)[&#x27;version&#x27;] == nv.widget.__frontend_version__
E       AssertionError: assert &#x27;3.1.5&#x27; == &#x27;4.0&#x27;
E
E         - 4.0
E         + 3.1.5

tests/test_version.py:12: AssertionError
=========================== short test summary info ============================
FAILED tests/test_version.py::test_make_sure_versions_matched - AssertionError: assert &#x27;3.1.5&#x27; == &#x27;4.0&#x27;
============ 1 failed, 67 passed, 10 skipped, 2 deselected in 3.47s ============</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/b3x5l9nh34n8pgbc77fa2zwi0y5vam1v-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
    ax.bxp(stats, vert=vert)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/test_connection.py::test_password_isnt_displayed - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_connection_name - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_error_when_missing_driver[postgresql://-psycopg2-psycopg2] - assert &#x27;run this in your notebook: %pip install psycopg2&#x27; in &quot;No module nam...
FAILED src/tests/test_connection.py::test_properties - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_to_new_connection[None-postgresql://user:***@somedomain.com/db] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_to_new_connection[alias-alias] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_and_switching_connection[None-postgresql://user:***@somedomain.com/db] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_and_switching_connection[alias-alias] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
===== 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 41.47s =====
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

python314Packages.pytest-notebook
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/3l0yagw6v3w8if7lc5fjp9l7c41h6l7m-pytest9-collect-hook.patch
patching file pytest_notebook/plugin.py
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

python314Packages.otcextensions
<pre> - Worker 204 (10 tests) =&gt; 0:00:00.199394
 - Worker 205 (10 tests) =&gt; 0:00:00.164984
 - Worker 206 (10 tests) =&gt; 0:00:00.267711
 - Worker 207 (10 tests) =&gt; 0:00:00.172931
 - Worker 208 (10 tests) =&gt; 0:00:00.196614
 - Worker 209 (10 tests) =&gt; 0:00:00.200865
 - Worker 210 (10 tests) =&gt; 0:00:00.303064
 - Worker 211 (10 tests) =&gt; 0:00:00.193921
 - Worker 212 (10 tests) =&gt; 0:00:00.331558
 - Worker 213 (10 tests) =&gt; 0:00:00.254281
 - Worker 214 (10 tests) =&gt; 0:00:00.960658
 - Worker 215 (10 tests) =&gt; 0:00:00.246497
 - Worker 216 (10 tests) =&gt; 0:00:00.357101
 - Worker 217 (10 tests) =&gt; 0:00:00.195696
 - Worker 218 (10 tests) =&gt; 0:00:00.157253
 - Worker 219 (10 tests) =&gt; 0:00:00.264703
 - Worker 220 (10 tests) =&gt; 0:00:00.202687
 - Worker 221 (10 tests) =&gt; 0:00:00.178941
 - Worker 222 (10 tests) =&gt; 0:00:00.185232
 - Worker 223 (10 tests) =&gt; 0:00:00.125272</pre>

python314Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PrioritizedSamplerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PrioritizedSliceSamplerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[QValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[R3MTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RandomCropTensorDictConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RemoveEmptySpecsConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RenameTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[Reward2GoTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RewardSumConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ActionMaskConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[AggregatorConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[BurnInTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CatTensorsConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CenterCropConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CropConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DTypeCastTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DeviceCastTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DiscreteActionProjectionConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
= 1 failed, 25530 passed, 3542 skipped, 69 xfailed, 44408 warnings, 3 rerun in 971.25s (0:16:11) =</pre>
