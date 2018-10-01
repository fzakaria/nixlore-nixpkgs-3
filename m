From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Mon, 01 Oct 2018 19:39:33 +0000
Message-ID: <47609.c426036178@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-426036178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47609&attempt_id=ee742a4c-cb27-4cb1-8b5e-09a0b39474d7)

Attempted: heptio-ark

Partial log (click to expand)
```
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/labels
github.com/heptio/ark/vendor/github.com/golang/protobuf/ptypes/any
github.com/heptio/ark/vendor/github.com/golang/protobuf/ptypes/duration
github.com/heptio/ark/vendor/github.com/golang/protobuf/ptypes/timestamp
github.com/heptio/ark/vendor/github.com/golang/protobuf/ptypes
github.com/heptio/ark/vendor/github.com/googleapis/gnostic/extensions
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/util/intstr
github.com/heptio/ark/vendor/k8s.io/apimachinery/pkg/runtime/schema
builder for '/nix/store/10qp3vr9w7zw2jsdprvffkiwhrsf1wzz-heptio-ark-0.9.6.drv' failed with exit code 51
error: build of '/nix/store/10qp3vr9w7zw2jsdprvffkiwhrsf1wzz-heptio-ark-0.9.6.drv' failed
```
