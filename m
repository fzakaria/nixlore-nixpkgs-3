From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.turbohtml: 1.17.0 -> 1.18.2
Date: Wed, 30 Dec 2026 04:29:49 +0000
Message-ID: <608334.c8209902526@nixpkgs.nixlore.dev>
In-Reply-To: <608334@nixpkgs.nixlore.dev>
References: <608334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608334#issuecomment-8209902526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608334`
Commit: `b6540713fd5311db2a2beb8b8aeff4cba1c6a8fe`

---
### `x86_64-linux`

  ❌ 40 packages failed to build:

- python314Packages.batchspawner
- kirocrew
- python314Packages.dockerspawner
- python314Packages.argostranslate
- python314Packages.cltk
- markitdown-mcp
- libretranslate (python314Packages.libretranslate)
- owocr
- python314Packages.jupyterhub
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.argos-translate-files
- python314Packages.jupyterhub-systemdspawner
- python314Packages.fastai
- python314Packages.jupysql
- python314Packages.kokoro
- python314Packages.nglview
- python314Packages.defeatbeta-api
- python314Packages.oauthenticator
- python314Packages.osmnx
- python314Packages.mmengine
- python314Packages.pysbd
- python314Packages.pytest-notebook
- python314Packages.mmcv
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- hindsight-api-slim
- python314Packages.textnets
- python314Packages.torchrl
- python314Packages.translatehtml
- wolfram-notebook
- aider-chat-with-browser
- tts
- aider-chat-full
- unstructured-api
- python314Packages.unstructured
- alpaca

  ✅ 175 packages built:

- jupyter
- python314Packages.ansible-kernel
- kaggle (python314Packages.kaggle)
- opsdroid
- nbqa
- python314Packages.bayesian-optimization
- python314Packages.array-record
- cgt-calc
- aclpubcheck
- mlflow-server
- python314Packages.coffea
- python314Packages.cometx
- python314Packages.bqscales
- python314Packages.aligator
- python314Packages.crocoddyl
- cai
- python314Packages.compressed-tensors
- jupyter-all
- python314Packages.cleanlab
- minari (python314Packages.minari)
- python314Packages.edward
- python314Packages.etils
- python314Packages.euporie
- python314Packages.experiment-utilities
- python314Packages.extra-streamlit-components
- python314Packages.dmt-core
- python314Packages.clu
- python314Packages.brax
- python314Packages.folium
- python314Packages.guidance
- python314Packages.guidance-stitch
- python314Packages.fireworks-ai
- python314Packages.bqplot
- python314Packages.ipydatagrid
- python314Packages.ipylab
- python314Packages.ipympl
- python314Packages.ipycanvas
- python314Packages.ipytablewidgets
- python314Packages.grain
- python314Packages.jupyter
- python314Packages.fastjet
- python314Packages.jupyter-book
- python314Packages.jupyter-lsp
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.jupyter-server
- python314Packages.jupyter-server-fileid
- python314Packages.jupyter-server-mathjax
- python314Packages.jupyter-sphinx
- python314Packages.flax
- python314Packages.ale-py
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-collaboration
- python314Packages.jupyterlab
- python314Packages.jupyterlab-execute-time
- python314Packages.evosax
- python314Packages.jupyterlab-git-core
- python314Packages.jupyter-contrib-core
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-server
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-vim
- python314Packages.jupytext
- python314Packages.keras
- python314Packages.jupyterlite-sphinx
- python314Packages.langchain-fireworks
- crewai (python314Packages.crewai)
- python314Packages.jupyter-themes
- python314Packages.livelossplot
- python314Packages.labelbox
- python314Packages.memestra
- ihaskell
- python314Packages.mkdocs-jupyter
- python314Packages.gymnasium
- markitdown (python314Packages.markitdown)
- python314Packages.jupysql-plugin
- python314Packages.mlflow
- python314Packages.mujoco-mjx
- python314Packages.mpltoolbox
- python314Packages.msticpy
- python314Packages.nbconvert
- python314Packages.nbdime
- python314Packages.nbconflux
- python314Packages.nbexec
- python314Packages.nbclassic
- python314Packages.nbsphinx
- python314Packages.mujoco-warp
- python314Packages.lerobot
- python314Packages.notebook
- python314Packages.notebook-shim
- python314Packages.notedown
- python314Packages.nbsmoke
- python314Packages.orbax-checkpoint
- python314Packages.nikola
- python314Packages.orbax-export
- python314Packages.nix-kernel
- python314Packages.dm-sonnet
- python314Packages.pweave
- python314Packages.pydeck
- python314Packages.pyls-memestra
- python314Packages.pythreejs
- python314Packages.qgrid
- python314Packages.layoutparser
- python314Packages.retina-face
- python314Packages.sagemaker-mlflow
- python314Packages.scikit-rf
- frigate
- python314Packages.pdfplumber
- python314Packages.pettingzoo
- python314Packages.spacy-loggers
- python314Packages.plopp
- python314Packages.deepface
- python314Packages.st-pages
- python314Packages.kserve
- streamlit (python314Packages.streamlit)
- python314Packages.skrl
- python314Packages.streamlit-avatar
- python314Packages.scippneutron
- python314Packages.streamlit-echarts
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.streamlit-card
- sphinx-gallery (python314Packages.sphinx-gallery)
- python314Packages.shimmy
- python314Packages.tensorflow-datasets
- python314Packages.thinc
- python314Packages.tianshou
- python314Packages.stable-baselines3
- python314Packages.torchtitan
- python314Packages.tsfresh
- python314Packages.turbohtml
- spyder (python314Packages.spyder)
- python314Packages.unidic
- python314Packages.unstructured-api-tools
- python314Packages.mim-solvers
- python314Packages.unstructured-inference
- python314Packages.mtcnn
- python314Packages.vega
- python314Packages.vector
- python314Packages.pymoo
- python314Packages.wasabi
- adscan
- python314Packages.vegafusion
- python314Packages.vmas
- python314Packages.k-diffusion
- python314Packages.botorch
- python314Packages.skops
- python314Packages.waymax
- python314Packages.ax-platform
- smbcrawler
- tocpdf
- vllm (python314Packages.vllm)
- python314Packages.flowjax
- python314Packages.mlcroissant
- python314Packages.bambi
- python314Packages.oryx
- python314Packages.numpyro
- python314Packages.weasel
- python314Packages.optuna-dashboard
- python314Packages.tensorflow-probability
- python314Packages.rlax
- python314Packages.wandb
- python314Packages.nutpie
- python314Packages.syne-tune
- python314Packages.distrax
- python314Packages.streamlit-folium
- convertx
- python314Packages.otter-grader
- sageWithDoc
- sage
- rstudioServerWrapper
- paperless-ngx
- quarto
- rstudio-server
- rstudioWrapper
- rstudio

---

Error logs: `x86_64-linux`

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
buildPhase completed in 2 minutes 41 seconds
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

python314Packages.jupyterhub
<pre>153    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-in-b]
153    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-in-a-b]
152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
============================= slowest 10 durations =============================
18.37s call     jupyterhub/tests/test_app.py::test_help_all
15.45s call     jupyterhub/tests/test_app.py::test_token_app
10.01s call     jupyterhub/tests/test_app.py::test_show_config
7.56s call     jupyterhub/tests/test_app.py::test_generate_config
7.05s call     jupyterhub/tests/test_shares.py::test_share_flow_full
5.52s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
5.05s call     jupyterhub/tests/test_roles.py::test_server_token_role
3.33s teardown jupyterhub/tests/test_services.py::test_managed_service
2.54s call     jupyterhub/tests/test_shares.py::test_accept_share_page_next_url[True-{USER_URL}lab/tree/notebook.ipynb?param=5-]
2.39s call     jupyterhub/tests/test_app.py::test_resume_spawners
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_app.py::test_show_config - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/m25558qh08q0f75xw8nkmffjhn...
==== 1 failed, 436 passed, 23 deselected, 11 warnings in 175.21s (0:02:55) =====</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/6xql5crlrcdxb78hnbmi3y44n7j98pap-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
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
= 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 212.67s (0:03:32) =
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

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
============ 1 failed, 67 passed, 10 skipped, 2 deselected in 3.18s ============</pre>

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

python314Packages.spacy
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.14/site-packages/spacy/tests/pipeline/test_entity_ruler.py::test_entity_ruler_multiprocessing[entity_ruler-1] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt; at 0x7fffdc60b3d0&gt;
when serializing tuple item 2
when serializing dict item &#x27;a&#x27;
when serializing tuple item 0
when serializing tuple item 4
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
FAILED lib/python3.14/site-packages/spacy/tests/pipeline/test_entity_ruler.py::test_entity_ruler_multiprocessing[future_entity_ruler-1] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt; at 0x7fffdc60b3d0&gt;
when serializing tuple item 2
when serializing dict item &#x27;a&#x27;
when serializing tuple item 0
when serializing tuple item 4
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
= 2 failed, 3605 passed, 565 skipped, 24 xfailed, 7 xpassed, 2112 warnings in 90.60s (0:01:30) =</pre>

python314Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StackConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StorageConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictModuleConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictPrimerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TimeMaxPoolConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TokenizerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnaryTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnityMLAgentsEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnsqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VC1TransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPRewardTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecGymEnvTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormV2Config] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[WriterConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
= 1 failed, 25530 passed, 3542 skipped, 69 xfailed, 44274 warnings, 3 rerun in 1519.02s (0:25:19) =</pre>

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
