From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Tue, 27 Nov 2018 15:39:49 +0000
Message-ID: <50672.c442104507@nixpkgs.nixlore.dev>
In-Reply-To: <50672@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#issuecomment-442104507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50672&attempt_id=690d0208-8c97-45da-91da-c2e77d703d9d)

Attempted: pythonPackages.tensorflow

Partial log (click to expand)
```
cannot link '/nix/store/.links/1rzsr21khppp3kc33qa3x45b645nmnwazv9w4a60s1sj6xiszhy1' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/include/tensorflow/core/util/mkl_util.h': No space left on device
cannot link '/nix/store/.links/0020qq6kxd2vicqckx94kmli1awryysbkzfc0qp7yy2124gh410z' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/python/ops/template.pyc': No space left on device
cannot link '/nix/store/.links/03jkvkmkd739rjk5zri4ckyxfnzwyc6kb37bbvdhgxxvwmnp82j5' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/core/protobuf/debug_pb2.pyc': No space left on device
cannot link '/nix/store/.links/14j4ls6f5qddl5z891n6a1kfpf25wknsfzv2fzqjcqscw5003jvh' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/contrib/data/python/ops/readers.pyc': No space left on device
cannot link '/nix/store/.links/1vawl2bj65zg55wg97shr3lv5jazpcag0ykjvlilsjclkk8bkjkj' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/contrib/gan/python/estimator/python/gan_estimator_impl.py': No space left on device
cannot link '/nix/store/.links/19665cqczrmvl3hjlvsyj40r5mcwa6c69jwy0kahw5knr22s8z3y' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/contrib/gan/__init__.pyc': No space left on device
cannot link '/nix/store/.links/1glvih5anasrxjldzbkszg0kkgwd07f9kd4gc9kc46qjm9yrnnws' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/contrib/slim/python/slim/data/dataset.pyc': No space left on device
cannot link '/nix/store/.links/0v6vrbz4vr8xapa5i8hg51c7y1zxz296zdxal6mxml9pxzhrw19b' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/contrib/boosted_trees/estimator_batch/distillation_loss.pyc': No space left on device
cannot link '/nix/store/.links/030f2qjy27r4mg6w8l55anzx997wln33p6hqigvc2lg20a6p0kpl' to '/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0/lib/python2.7/site-packages/tensorflow/contrib/tensor_forest/python/ops/gen_model_ops.py': No space left on device
/nix/store/np6ng5ap0r60zaiqpv7pl8l8i47ba25y-python2.7-tensorflow-1.11.0
```
