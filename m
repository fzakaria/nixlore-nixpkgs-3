From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.11.0 -> 1.11.1
Date: Sun, 23 Sep 2018 12:01:33 +0000
Message-ID: <47211.c423811448@nixpkgs.nixlore.dev>
In-Reply-To: <47211@nixpkgs.nixlore.dev>
References: <47211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47211#issuecomment-423811448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47211&attempt_id=8819209b-c45b-453d-9216-8c3754a1ba02)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1/lib  /nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1/bin
patching script interpreter paths in /nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1
/nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s3nl02c26303mfjvaaxnc19f8ks9hc8c-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1...
wrapping `/nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1/bin/pre-commit-validate-config'...
wrapping `/nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1/bin/pre-commit'...
wrapping `/nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1/bin/pre-commit-validate-manifest'...
/nix/store/g12kkaazx9f3jahbmw117irllqmm0bl9-pre_commit-1.11.1
```
