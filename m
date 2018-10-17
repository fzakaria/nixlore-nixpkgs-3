From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Wed, 17 Oct 2018 15:12:59 +0000
Message-ID: <48631.c430669053@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430669053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48631&attempt_id=e7b43a83-2dfb-4c68-95a8-cb86fe9220b1)

Attempted: grafana

Partial log (click to expand)
```
github.com/grafana/grafana/vendor/github.com/grafana/grafana-plugin-model/go/datasource
github.com/grafana/grafana/pkg/plugins/datasource/wrapper
github.com/grafana/grafana/pkg/services/sqlstore/migrator
github.com/grafana/grafana/pkg/services/search
github.com/grafana/grafana/pkg/services/dashboards
github.com/grafana/grafana/pkg/plugins
github.com/grafana/grafana/pkg/api/pluginproxy
github.com/grafana/grafana/pkg/tsdb/stackdriver
builder for '/nix/store/ig9kqq3vw61g51ajfz0g0xhfww3fy7qi-grafana-5.3.1.drv' failed with exit code 44
error: build of '/nix/store/ig9kqq3vw61g51ajfz0g0xhfww3fy7qi-grafana-5.3.1.drv' failed
```
