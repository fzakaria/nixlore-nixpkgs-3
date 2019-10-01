From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Tue, 01 Oct 2019 16:07:50 +0000
Message-ID: <69279.r295720504@nixpkgs.nixlore.dev>
In-Reply-To: <69279@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#pullrequestreview-295720504
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a few regressions, 6 of these fail on master (tensorflow-gpu has incorrect hash), but 19 fail on this PR

```
19 package failed to build:
libtensorflow python27Packages.baselines python27Packages.dm-sonnet python27Packages.edward python27Packages.graph_nets python27Packages.tensorflow python27Packages.tensorflow-probability python27Packages.tensorflowWithCuda python27Packages.tflearn python37Packages.baselines python37Packages.dm-sonnet python37Packages.edward python37Packages.graph_nets python37Packages.optuna python37Packages.rl-coach python37Packages.tensorflow python37Packages.tensorflow-probability python37Packages.tensorflowWithCuda python37Packages.tflearn

2 package were build:
bazel-watcher envoy
```
