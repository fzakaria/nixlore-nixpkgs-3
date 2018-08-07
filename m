From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 16:19:45 +0000
Message-ID: <44616.c411115666@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411115666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=56208d46-26a1-41a2-b390-bec5ec6eb5b9)

Attempted: caffe

Partial log (click to expand)
```
I0807 16:19:30.977342 3001267072 caffe.cpp:313] Batch 20, prob = 0.000976626
I0807 16:19:30.977351 3001267072 caffe.cpp:313] Batch 20, prob = 0.000865289
I0807 16:19:30.977360 3001267072 caffe.cpp:313] Batch 20, prob = 0.00102131
I0807 16:19:30.977370 3001267072 caffe.cpp:313] Batch 20, prob = 0.00102944
I0807 16:19:30.977378 3001267072 caffe.cpp:313] Batch 20, prob = 0.000867973
I0807 16:19:30.977387 3001267072 caffe.cpp:313] Batch 20, prob = 0.000949143
I0807 16:19:30.977396 3001267072 caffe.cpp:313] Batch 20, prob = 0.000924369
I0807 16:19:30.977406 3001267072 caffe.cpp:313] Batch 20, prob = 0.000987476
building of '/nix/store/66w7i7xqs67x78g1ifwi6lr68j7kmfhh-caffe-1.0.drv' timed out after 1800 seconds
error: build of '/nix/store/66w7i7xqs67x78g1ifwi6lr68j7kmfhh-caffe-1.0.drv' failed
```
