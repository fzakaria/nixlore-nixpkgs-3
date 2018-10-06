From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Sat, 06 Oct 2018 17:27:40 +0000
Message-ID: <47609.c427591918@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-427591918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47609&attempt_id=88931778-f66d-48df-ab0f-0c8b475551aa)

Attempted: heptio-ark

Partial log (click to expand)
```
github.com/heptio/ark/vendor/github.com/sirupsen/logrus
github.com/heptio/ark/vendor/github.com/golang/protobuf/ptypes
github.com/heptio/ark/vendor/github.com/googleapis/gnostic/extensions
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/util/yaml
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime/schema
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/util/intstr
github.com/heptio/ark/vendor/github.com/googleapis/gnostic/compiler
github.com/heptio/ark/vendor/github.com/googleapis/gnostic/OpenAPIv2
builder for '/nix/store/7s5916wfxf47zfdx253yn0zxvx3p061a-heptio-ark-0.9.6.drv' failed with exit code 53
error: build of '/nix/store/7s5916wfxf47zfdx253yn0zxvx3p061a-heptio-ark-0.9.6.drv' failed
```
