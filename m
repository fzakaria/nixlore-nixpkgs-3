From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 07:16:33 +0000
Message-ID: <46103.c418990482@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418990482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46103&attempt_id=36e2ae7d-323c-437e-8df0-e6b4a4cc74ac)

Attempted: haskellPackages.tensorflow-mnist-input-data

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/7dhijl4mh1b5rnbvdn9s2lxxqp1ifkq9-tensorflow-mnist-input-data-0.1.0.0-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7dhijl4mh1b5rnbvdn9s2lxxqp1ifkq9-tensorflow-mnist-input-data-0.1.0.0-data
checking for references to /build in /nix/store/7dhijl4mh1b5rnbvdn9s2lxxqp1ifkq9-tensorflow-mnist-input-data-0.1.0.0-data...
shrinking RPATHs of ELF executables and libraries in /nix/store/h711g6cmliz4qvwx32i4gpdlfl3sdai2-tensorflow-mnist-input-data-0.1.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h711g6cmliz4qvwx32i4gpdlfl3sdai2-tensorflow-mnist-input-data-0.1.0.0-doc
checking for references to /build in /nix/store/h711g6cmliz4qvwx32i4gpdlfl3sdai2-tensorflow-mnist-input-data-0.1.0.0-doc...
/nix/store/jag6yf2x30x2j5kmljk4xsm2d83brig0-tensorflow-mnist-input-data-0.1.0.0
```
