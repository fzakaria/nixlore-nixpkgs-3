From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simple-parsing: 0.1.9 -> 0.1.10
Date: Wed, 16 Dec 2026 21:47:53 +0000
Message-ID: <603246.c7786850016@nixpkgs.nixlore.dev>
In-Reply-To: <603246@nixpkgs.nixlore.dev>
References: <603246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603246#issuecomment-7786850016
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603246`
Commit: `3e64e92a9b3947dd8ca8bd2eb08d33c79152555d`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.torchrl
- python314Packages.torchrl

  ✅ 90 packages built:

- minari
- frigate
- python313Packages.ale-py
- python313Packages.array-record
- python313Packages.ax-platform
- python313Packages.botorch
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.bambi
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.clu
- python313Packages.edward
- python313Packages.etils
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.grain
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.mlcroissant
- python313Packages.mtcnn
- python313Packages.mujoco-mjx
- python313Packages.mujoco-warp
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.dm-sonnet
- python313Packages.optuna-dashboard
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.simple-parsing
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.pettingzoo
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.torchtitan
- python313Packages.vmas
- python313Packages.waymax
- python314Packages.ale-py
- python314Packages.array-record
- python314Packages.ax-platform
- python314Packages.bambi
- python314Packages.botorch
- python314Packages.cleanlab
- python314Packages.clu
- python314Packages.deepface
- python314Packages.distrax
- python314Packages.dm-sonnet
- python314Packages.edward
- python314Packages.etils
- python314Packages.evosax
- python314Packages.flax
- python314Packages.flowjax
- python314Packages.grain
- python314Packages.gymnasium
- python314Packages.keras
- python314Packages.lerobot
- python314Packages.minari
- python314Packages.mlcroissant
- python314Packages.mtcnn
- python314Packages.mujoco-mjx
- python314Packages.mujoco-warp
- python314Packages.numpyro
- python314Packages.nutpie
- python314Packages.optuna-dashboard
- python314Packages.orbax-checkpoint
- python314Packages.orbax-export
- python314Packages.pettingzoo
- python314Packages.retina-face
- python314Packages.rlax
- python314Packages.shimmy
- python314Packages.simple-parsing
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.syne-tune
- python314Packages.tensorflow-datasets
- python314Packages.tensorflow-probability
- python314Packages.tianshou
- python314Packages.torchtitan
- python314Packages.vmas
- python314Packages.waymax
- python314Packages.brax

---
### `aarch64-linux`

  ✅ 92 packages built:

- frigate
- python313Packages.ale-py
- python313Packages.array-record
- minari
- python313Packages.ax-platform
- python313Packages.botorch
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.etils
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.grain
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.mlcroissant
- python313Packages.mtcnn
- python313Packages.mujoco-mjx
- python313Packages.mujoco-warp
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.pettingzoo
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.simple-parsing
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.torchrl
- python313Packages.torchtitan
- python313Packages.bambi
- python313Packages.waymax
- python314Packages.ale-py
- python314Packages.array-record
- python314Packages.ax-platform
- python313Packages.vmas
- python314Packages.bambi
- python314Packages.brax
- python314Packages.cleanlab
- python314Packages.clu
- python314Packages.deepface
- python314Packages.distrax
- python314Packages.dm-sonnet
- python314Packages.edward
- python314Packages.etils
- python314Packages.evosax
- python314Packages.flax
- python314Packages.flowjax
- python314Packages.grain
- python314Packages.gymnasium
- python314Packages.keras
- python314Packages.lerobot
- python314Packages.minari
- python314Packages.mlcroissant
- python314Packages.mtcnn
- python314Packages.mujoco-mjx
- python314Packages.mujoco-warp
- python314Packages.numpyro
- python314Packages.nutpie
- python314Packages.optuna-dashboard
- python314Packages.orbax-checkpoint
- python314Packages.orbax-export
- python314Packages.pettingzoo
- python314Packages.retina-face
- python314Packages.rlax
- python314Packages.shimmy
- python314Packages.simple-parsing
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.syne-tune
- python314Packages.tensorflow-datasets
- python314Packages.tensorflow-probability
- python314Packages.tianshou
- python314Packages.botorch
- python314Packages.torchrl
- python314Packages.torchtitan
- python314Packages.waymax
- python314Packages.vmas

---
### `aarch64-darwin`

  ✅ 14 packages built:

- python313Packages.array-record
- python313Packages.etils
- python313Packages.grain
- python313Packages.mlcroissant
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.simple-parsing
- python314Packages.array-record
- python314Packages.grain
- python314Packages.mlcroissant
- python314Packages.orbax-checkpoint
- python314Packages.orbax-export
- python314Packages.simple-parsing
- python314Packages.etils

---

python313Packages.torchrl
<pre>FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_basic - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_from_name - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_collectors.py::TestCollectorRemoteHelpers::test_ray_map_fn_and_get_distant_attr - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_initialization - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_collectors.py::TestCollectorStats::test_ray_stats_during_collection - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_stats - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_with_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_update_if_present - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_iter - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_serialization - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_execution_with_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_construct_from_replay_buffer_service_backend - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_replay_with_gloo_transport - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_mcadvantage_transform_factory - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_clone_preserves_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/transforms/test_module_transforms.py::TestModuleTransform::test_ray_extension - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/transforms/test_module_transforms.py::TestRayModuleTransform::test_ray_module_transform_scheme_flow - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_loggers.py::TestRayLogger::test_log_scalar - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
= 19 failed, 25545 passed, 3509 skipped, 69 xfailed, 44415 warnings, 63 rerun in 570.68s (0:09:30) =</pre>

python314Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DiscreteActionProjectionConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_basic - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_from_name - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_collectors.py::TestCollectorRemoteHelpers::test_ray_map_fn_and_get_distant_attr - ray.exceptions.OutOfMemoryError: 2 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_initialization - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_collectors.py::TestCollectorStats::test_ray_stats_during_collection - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_with_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_stats - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_update_if_present - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_execution_with_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_iter - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_serialization - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_clone_preserves_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_replay_with_gloo_transport - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/rb/test_rb_distributed.py::TestRayRB::test_ray_rb_mcadvantage_transform_factory - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_loggers.py::TestRayLogger::test_log_scalar - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/transforms/test_module_transforms.py::TestModuleTransform::test_ray_extension - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_loggers.py::TestRayLogger::test_errors_are_synchronous - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
= 18 failed, 25513 passed, 3542 skipped, 69 xfailed, 44397 warnings, 61 rerun in 564.14s (0:09:24) =</pre>
