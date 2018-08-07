From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 16:00:13 +0000
Message-ID: <44616.c411109050@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411109050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=5309689a-caaa-4d8a-9317-6526c9d5d3e3)

Attempted: caffe

Partial log (click to expand)
```
I0807 15:59:56.011777  3313 caffe.cpp:313] Batch 45, prob = 0.00106234
I0807 15:59:56.011808  3313 caffe.cpp:313] Batch 45, prob = 0.000977964
I0807 15:59:56.011827  3313 caffe.cpp:313] Batch 45, prob = 0.000912752
I0807 15:59:56.011842  3313 caffe.cpp:313] Batch 45, prob = 0.000863734
I0807 15:59:56.011857  3313 caffe.cpp:313] Batch 45, prob = 0.00103721
I0807 15:59:56.011873  3313 caffe.cpp:313] Batch 45, prob = 0.000941304
I0807 15:59:56.011888  3313 caffe.cpp:313] Batch 45, prob = 0.00121647
I0807 15:59:56.011901  3313 caffe.cpp:313] Batch 45, prob = 0.00111082
building of '/nix/store/ravx02bz7n26z2a75kzg7bk2r9vds9df-caffe-1.0.drv' timed out after 3600 seconds
error: build of '/nix/store/ravx02bz7n26z2a75kzg7bk2r9vds9df-caffe-1.0.drv' failed
```
