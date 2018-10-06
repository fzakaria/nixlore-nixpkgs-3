From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Sat, 06 Oct 2018 17:13:21 +0000
Message-ID: <47609.c427590807@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-427590807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47609&attempt_id=2fbe8bc9-451c-4529-a6d4-af9a235931cf)

Attempted: heptio-ark

Partial log (click to expand)
```
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/util/intstr
github.com/heptio/ark/vendor/github.com/googleapis/gnostic/OpenAPIv2
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime/serializer/recognizer
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime/serializer/streaming
github.com/heptio/ark/vendor/k8s.io/client-go/tools/clientcmd/api
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime/serializer/versioning
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime/serializer/protobuf
builder for '/nix/store/7s5916wfxf47zfdx253yn0zxvx3p061a-heptio-ark-0.9.6.drv' failed with exit code 37
error: build of '/nix/store/7s5916wfxf47zfdx253yn0zxvx3p061a-heptio-ark-0.9.6.drv' failed
```
