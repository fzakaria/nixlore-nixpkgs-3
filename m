From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.0 -> 0.4.1
Date: Thu, 30 Aug 2018 10:04:07 +0000
Message-ID: <45773.c417265072@nixpkgs.nixlore.dev>
In-Reply-To: <45773@nixpkgs.nixlore.dev>
References: <45773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45773#issuecomment-417265072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45773&attempt_id=ce1e437e-e0d0-44de-8951-bf57d3036cbb)

Attempted: python36Packages.pytorch, python27Packages.pytorch, python36Packages.torchvision, python27Packages.torchvision

Partial log (click to expand)
```
torch/csrc/jit/generated/register_aten_ops.cpp:15763:2: note: variable tracking size limit exceeded with -fvar-tracking-assignments, retrying without
 }} // namespace torch::jit
  ^
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/build/source -I/build/source/torch/lib/tmp_install/include -I/build/source/torch/lib/tmp_install/include/TH -I/build/source/torch/lib/tmp_install/include/THNN -I/build/source/torch/lib/tmp_install/include/ATen -I/build/source/third_party/pybind11/include -I/build/source/torch/csrc -Ibuild/third_party -I/nix/store/d03g3fr5qsg3v97rjvflm98bgyk4s5kf-python3.6-numpy-1.14.5/lib/python3.6/site-packages/numpy/core/include -I/build/source/torch/lib/tmp_install/include/THD -I/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/include/python3.6m -c torch/csrc/onnx/onnx.npb.cpp -o build/temp.linux-x86_64-3.6/torch/csrc/onnx/onnx.npb.o -D_THP_CORE -DONNX_NAMESPACE=onnx_torch -std=c++11 -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -Wno-write-strings -Wno-zero-length-array -Wno-unknown-pragmas -Wno-deprecated-declarations -fno-strict-aliasing -Wno-missing-braces -DUSE_NUMPY -DUSE_DISTRIBUTED
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/build/source -I/build/source/torch/lib/tmp_install/include -I/build/source/torch/lib/tmp_install/include/TH -I/build/source/torch/lib/tmp_install/include/THNN -I/build/source/torch/lib/tmp_install/include/ATen -I/build/source/third_party/pybind11/include -I/build/source/torch/csrc -Ibuild/third_party -I/nix/store/d03g3fr5qsg3v97rjvflm98bgyk4s5kf-python3.6-numpy-1.14.5/lib/python3.6/site-packages/numpy/core/include -I/build/source/torch/lib/tmp_install/include/THD -I/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/include/python3.6m -c torch/csrc/onnx/onnx.cpp -o build/temp.linux-x86_64-3.6/torch/csrc/onnx/onnx.o -D_THP_CORE -DONNX_NAMESPACE=onnx_torch -std=c++11 -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -Wno-write-strings -Wno-zero-length-array -Wno-unknown-pragmas -Wno-deprecated-declarations -fno-strict-aliasing -Wno-missing-braces -DUSE_NUMPY -DUSE_DISTRIBUTED
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/build/source -I/build/source/torch/lib/tmp_install/include -I/build/source/torch/lib/tmp_install/include/TH -I/build/source/torch/lib/tmp_install/include/THNN -I/build/source/torch/lib/tmp_install/include/ATen -I/build/source/third_party/pybind11/include -I/build/source/torch/csrc -Ibuild/third_party -I/nix/store/d03g3fr5qsg3v97rjvflm98bgyk4s5kf-python3.6-numpy-1.14.5/lib/python3.6/site-packages/numpy/core/include -I/build/source/torch/lib/tmp_install/include/THD -I/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/include/python3.6m -c torch/csrc/autograd/generated/Functions.cpp -o build/temp.linux-x86_64-3.6/torch/csrc/autograd/generated/Functions.o -D_THP_CORE -DONNX_NAMESPACE=onnx_torch -std=c++11 -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -Wno-write-strings -Wno-zero-length-array -Wno-unknown-pragmas -Wno-deprecated-declarations -fno-strict-aliasing -Wno-missing-braces -DUSE_NUMPY -DUSE_DISTRIBUTED
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/build/source -I/build/source/torch/lib/tmp_install/include -I/build/source/torch/lib/tmp_install/include/TH -I/build/source/torch/lib/tmp_install/include/THNN -I/build/source/torch/lib/tmp_install/include/ATen -I/build/source/third_party/pybind11/include -I/build/source/torch/csrc -Ibuild/third_party -I/nix/store/d03g3fr5qsg3v97rjvflm98bgyk4s5kf-python3.6-numpy-1.14.5/lib/python3.6/site-packages/numpy/core/include -I/build/source/torch/lib/tmp_install/include/THD -I/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/include/python3.6m -c torch/csrc/autograd/generated/python_torch_functions.cpp -o build/temp.linux-x86_64-3.6/torch/csrc/autograd/generated/python_torch_functions.o -D_THP_CORE -DONNX_NAMESPACE=onnx_torch -std=c++11 -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -Wno-write-strings -Wno-zero-length-array -Wno-unknown-pragmas -Wno-deprecated-declarations -fno-strict-aliasing -Wno-missing-braces -DUSE_NUMPY -DUSE_DISTRIBUTED
building of '/nix/store/qhxdrdvgnipw11bb5hr0x6nmyaknxiba-python3.6-pytorch-0.4.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9d6kpa0as4jga0km7zjrcljwc1picjym-python3.6-torchvision-0.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8wf0f1jg5jpwf9h4974bxjagqlhxkl90-python2.7-pytorch-0.4.1.drv', '/nix/store/9d6kpa0as4jga0km7zjrcljwc1picjym-python3.6-torchvision-0.2.1.drv', '/nix/store/hb71vh283rnnpabkzmykgcrysrdwn8lg-python2.7-torchvision-0.2.1.drv', '/nix/store/qhxdrdvgnipw11bb5hr0x6nmyaknxiba-python3.6-pytorch-0.4.1.drv' failed
```
