From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.3.2 -> 5.3.4 (backport)
Date: Tue, 13 Nov 2018 15:02:33 +0000
Message-ID: <50312.c438297371@nixpkgs.nixlore.dev>
In-Reply-To: <50312@nixpkgs.nixlore.dev>
References: <50312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50312#issuecomment-438297371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50312&attempt_id=3e3ddd48-dbb4-4b72-9383-d798e0223551)

Attempted: grafana

Partial log (click to expand)
```
github.com/grafana/grafana/pkg/plugins/datasource/wrapper
github.com/grafana/grafana/pkg/services/sqlstore/migrator
github.com/grafana/grafana/pkg/registry
github.com/grafana/grafana/pkg/services/search
github.com/grafana/grafana/pkg/services/dashboards
github.com/grafana/grafana/pkg/plugins
github.com/grafana/grafana/pkg/api/pluginproxy
github.com/grafana/grafana/pkg/tsdb/stackdriver
builder for '/nix/store/s56p5kd9q4yikz4m5mk3as72k7xgsc00-grafana-5.3.4.drv' failed with exit code 47
error: build of '/nix/store/s56p5kd9q4yikz4m5mk3as72k7xgsc00-grafana-5.3.4.drv' failed
```
