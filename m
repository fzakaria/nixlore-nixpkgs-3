From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.2
Date: Thu, 25 Oct 2018 16:32:29 +0000
Message-ID: <49111.c433119704@nixpkgs.nixlore.dev>
In-Reply-To: <49111@nixpkgs.nixlore.dev>
References: <49111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49111#issuecomment-433119704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49111&attempt_id=8ed2360f-4f02-420f-b1c7-77226a403904)

Attempted: grafana

Partial log (click to expand)
```
github.com/grafana/grafana/vendor/github.com/prometheus/client_model/go
github.com/grafana/grafana/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
github.com/grafana/grafana/vendor/github.com/prometheus/common/expfmt
github.com/grafana/grafana/vendor/github.com/prometheus/client_golang/prometheus
github.com/grafana/grafana/pkg/models
github.com/grafana/grafana/pkg/tsdb/testdata
github.com/grafana/grafana/scripts/build
github.com/grafana/grafana/scripts/build/release_publisher
builder for '/nix/store/004s5rw6r8yk9cs2djjrvj8p2d023jwg-grafana-5.3.2.drv' failed with exit code 45
error: build of '/nix/store/004s5rw6r8yk9cs2djjrvj8p2d023jwg-grafana-5.3.2.drv' failed
```
