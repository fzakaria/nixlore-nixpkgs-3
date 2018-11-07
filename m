From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 20:02:26 +0000
Message-ID: <49776.c436758410@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436758410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=10f8d902-b707-45ed-a0a2-5e0bbaaa1b69)

Attempted: liblapack, shogun

Partial log (click to expand)
```
shrinking /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/share/shogun/examples/libshogun/classifier_mkl_svmlight_modelselection_bug
shrinking /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/share/shogun/examples/libshogun/serialization_basic_tests
shrinking /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/share/shogun/examples/libshogun/classifier_multiclasslinearmachine
shrinking /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/share/shogun/examples/libshogun/parameter_set_from_parameters
shrinking /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/lib/python2.7/site-packages/_modshogun.so
shrinking /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/lib/libshogun.so.18.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0/lib
patching script interpreter paths in /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0
checking for references to /build in /nix/store/c4xi5qa6jnnz3aj8sjp8rwb3vn7374ds-shogun-6.0.0...
```
