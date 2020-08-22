From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-optimize: 0.6 -> 0.7.4
Date: Sat, 22 Aug 2020 16:38:33 +0000
Message-ID: <89013.c678662514@nixpkgs.nixlore.dev>
In-Reply-To: <89013@nixpkgs.nixlore.dev>
References: <89013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89013#issuecomment-678662514
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error with nix-review:
```
builder for '/nix/store/9zqhqmbchwp8b6n5bwbqa13b039748z5-tensorflow-1.15.2.drv' failed with exit code 1; last 10 log lines:
      [Analy] Compiling .../eager/kernel_and_device.cc [for host]; 334s
      [Analy] Compiling tensorflow/c/kernels/bitcast_op.cc; 334s
      [Analy] Compiling tensorflow/c/kernels/bitcast_op.cc [for host]; 334s
      [Analy] Compiling .../common_runtime/eager/context.cc [for host]; 334s
      [Analy] Compiling .../eager/tensor_handle_data.cc [for host]; 334s
      [Analy] .../distributed_runtime/eager:remote_tensor_handle_data; 333s ...
  FAILED: Build did NOT complete successfully
  FAILED: Build did NOT complete successfully
  
  builder for '/nix/store/9zqhqmbchwp8b6n5bwbqa13b039748z5-tensorflow-1.15.2.drv' failed with exit code 1
cannot build derivation '/nix/store/sbzq5cg1zmcffyfswnh0j0fhg044w43v-python3.7-tensorflow-1.15.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/27qdxas0as50zmc02y5k7pglsdnbkmrq-python3.7-optuna-0.19.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/x40nlmcc1hn5pb3p6kfmplzmddcvkd47-env.drv': 3 dependencies couldn't be built
```
