From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 15:29:30 +0000
Message-ID: <44616.c411098149@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411098149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=00959f3b-6eac-4c96-a45b-9a5b39d455ce)

Attempted: caffe

Partial log (click to expand)
```
I0807 15:29:14.026806  3273 caffe.cpp:313] Batch 22, prob = 0.000999551
I0807 15:29:14.026811  3273 caffe.cpp:313] Batch 22, prob = 0.000926105
I0807 15:29:14.026816  3273 caffe.cpp:313] Batch 22, prob = 0.000925103
I0807 15:29:14.026821  3273 caffe.cpp:313] Batch 22, prob = 0.00115865
I0807 15:29:14.026826  3273 caffe.cpp:313] Batch 22, prob = 0.00104339
I0807 15:29:14.026832  3273 caffe.cpp:313] Batch 22, prob = 0.00101693
I0807 15:29:14.026837  3273 caffe.cpp:313] Batch 22, prob = 0.00106999
I0807 15:29:14.026842  3273 caffe.cpp:313] Batch 22, prob = 0.00115552
building of '/nix/store/4ch8xcknhbmvvqp3fyx4wlgwwayq5ckv-caffe-1.0.drv' timed out after 1800 seconds
error: build of '/nix/store/4ch8xcknhbmvvqp3fyx4wlgwwayq5ckv-caffe-1.0.drv' failed
```
