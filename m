From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shap: 0.52.0 -> 0.55.0
Date: Tue, 17 Mar 2026 09:49:24 +0000
Message-ID: <452662.c4073656510@nixpkgs.nixlore.dev>
In-Reply-To: <452662@nixpkgs.nixlore.dev>
References: <452662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452662#issuecomment-4073656510
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260317094924.lD-HwwXQKVFLZav9ngGeFiDYKAeGI5dnrl7S5LXAMxk@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452662`
Commit: `767ba1956156bdc28934b2b3b0db9040934e8904`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- dbx
- dbx.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 16 packages built:

- mlflow-server
- mlflow-server.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shap
- python314Packages.shap.dist

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- dbx
- dbx.dist
- mlflow-server
- mlflow-server.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shap
- python314Packages.shap.dist

  :white_check_mark: 6 packages built:

- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shap
- python313Packages.shap.dist

---
### `x86_64-darwin`

  :x: 18 packages failed to build:

- dbx
- dbx.dist
- mlflow-server
- mlflow-server.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

  :white_check_mark: 4 packages built:

- python313Packages.shap
- python313Packages.shap.dist
- python314Packages.shap
- python314Packages.shap.dist

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- dbx
- dbx.dist
- mlflow-server
- mlflow-server.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 8 packages built:

- python313Packages.shap
- python313Packages.shap.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shap
- python314Packages.shap.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-fill/xx-fill-sse2-u64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p16-sse2-u16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 98%] Linking C static library libxnnpack-microkernels-prod.a
[ 98%] Built target xnnpack-microkernels-prod
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.mmengine
<pre>  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_dist/test_dist.py::TestDistWithGLOOBackend::test_gather - RuntimeError: Process 1 terminated or timed out after {elapsed_time} seconds
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmpqbxmhtt0/20260317_043719/vis_data/config.py&#x27;
= 2 failed, 786 passed, 123 skipped, 96 deselected, 449 warnings in 1181.92s (0:19:41) =</pre>

---

Error logs: `aarch64-linux`

mlflow-server
<pre>https://cache.nixos.org/4s8xlisd7v6grhrgia9cy7sd3bpz3pry.narinfo
https://cache.nixos.org/4p6vvjx1sz56j8rfdnl77b3j2dy5346r.narinfo
https://cache.nixos.org/403wscwvxz4faxb0zc23jm8i96f0h01m.narinfo
https://cache.nixos.org/4js1s96cmkrrrs0w7qqafa4ynjxy1hp6.narinfo
https://cache.nixos.org/448yzlnc3mpgaxlwqjrh5m3x2dpyhpd2.narinfo
https://cache.nixos.org/2x8r6dcyhkyr0p2p60j2f9bxr64c3crv.narinfo
https://cache.nixos.org/3yp3dz6nb6ics0zq2i0dpzjcb3f3xnbi.narinfo
https://cache.nixos.org/3ar6kahnwjnkn0xr2pwr6sb456q55fjx.narinfo
https://cache.nixos.org/2ilpprrgbxxffhq71nbcglzvqz297pav.narinfo
https://cache.nixos.org/2c0k8ikiyphzdxj1fx4cnb63lizlx4j6.narinfo
https://cache.nixos.org/1lbphwchimpazs4v3pm6pv0ifaahydpi.narinfo
https://cache.nixos.org/1x9m459vx67jp4l0q72w945216l32ckl.narinfo
https://cache.nixos.org/01alrmlvdfgsfa0719npzmyhgn7rv9bn.narinfo
https://cache.nixos.org/21g1w1f1p343skiwj369pa4n83gsf967.narinfo
https://cache.nixos.org/182g5nz48ch2qs8j115hbdkn3d8fx8b9.narinfo
https://cache.nixos.org/09dkqiixd7ia71bkpzhyc5p2qss68lj2.narinfo
https://cache.nixos.org/0nx2wiqawj6qfm7d0p1j4l52zs5mxn65.narinfo
https://cache.nixos.org/0wnqms6n0pkvhsclp8kd61wvp4i3ql9q.narinfo
https://cache.nixos.org/12d38kx9gf2b5hj1b70zdw2clnhjd7gm.narinfo
https://cache.nixos.org/0jgdmdcqpskjsrgj2x3x4jbw01p5rj76.narinfo</pre>
