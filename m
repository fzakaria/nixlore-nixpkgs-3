From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 17:00:17 +0000
Message-ID: <44616.c411128583@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411128583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=1e02be06-326e-4e8b-96c9-b064ed8effb5)

Attempted: caffe

Partial log (click to expand)
```
I0807 17:00:01.170207  3314 caffe.cpp:313] Batch 44, prob = 0.000963745
I0807 17:00:01.170222  3314 caffe.cpp:313] Batch 44, prob = 0.000970502
I0807 17:00:01.170238  3314 caffe.cpp:313] Batch 44, prob = 0.00119094
I0807 17:00:01.170254  3314 caffe.cpp:313] Batch 44, prob = 0.000934112
I0807 17:00:01.170269  3314 caffe.cpp:313] Batch 44, prob = 0.00100334
I0807 17:00:01.170285  3314 caffe.cpp:313] Batch 44, prob = 0.0010535
I0807 17:00:01.170300  3314 caffe.cpp:313] Batch 44, prob = 0.00113937
I0807 17:00:01.170331  3314 caffe.cpp:313] Batch 44, prob = 0.000961296
building of '/nix/store/ravx02bz7n26z2a75kzg7bk2r9vds9df-caffe-1.0.drv' timed out after 3600 seconds
error: build of '/nix/store/ravx02bz7n26z2a75kzg7bk2r9vds9df-caffe-1.0.drv' failed
```
