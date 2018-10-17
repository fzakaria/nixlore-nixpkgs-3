From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Wed, 17 Oct 2018 15:07:06 +0000
Message-ID: <48631.c430666601@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430666601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48631&attempt_id=6decaa28-3579-4323-bc36-22c973b2371c)

Attempted: grafana

Partial log (click to expand)
```
github.com/grafana/grafana/pkg/setting
github.com/grafana/grafana/vendor/github.com/go-macaron/session/memcache
github.com/grafana/grafana/pkg/components/securejsondata
github.com/grafana/grafana/vendor/github.com/go-macaron/session/redis
github.com/grafana/grafana/vendor/github.com/prometheus/client_model/go
github.com/grafana/grafana/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
github.com/grafana/grafana/vendor/github.com/prometheus/common/expfmt
github.com/grafana/grafana/vendor/github.com/prometheus/client_golang/prometheus
builder for '/nix/store/ig9kqq3vw61g51ajfz0g0xhfww3fy7qi-grafana-5.3.1.drv' failed with exit code 51
error: build of '/nix/store/ig9kqq3vw61g51ajfz0g0xhfww3fy7qi-grafana-5.3.1.drv' failed
```
