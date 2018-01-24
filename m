From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: kubectl at 1.7.9 (alias for kubernetes with only kubectl component)
Date: Wed, 24 Jan 2018 01:37:01 +0000
Message-ID: <34126.r91042367@nixpkgs.nixlore.dev>
In-Reply-To: <34126@nixpkgs.nixlore.dev>
References: <34126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34126#pullrequestreview-91042367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
    k8s.io/kubernetes/hack/cmd/teststale
    k8s.io/kubernetes/vendor/github.com/jteeuwen/go-bindata/go-bindata
+++ [0124 01:32:41] Generating bindata:
    test/e2e/generated/gobindata_util.go
/build/source /build/source/test/e2e/generated
/build/source/test/e2e/generated
+++ [0124 01:33:17] Building go targets for linux/arm64:
    cmd/libs/go2idl/openapi-gen
building of '/nix/store/2kmsfqhlwp6c1bg6icbgpr5gisfk9r6z-kubectl-1.7.9.drv' timed out after 3200 seconds
error: build of '/nix/store/2kmsfqhlwp6c1bg6icbgpr5gisfk9r6z-kubectl-1.7.9.drv' failed
```
