From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.3.1 -> 5.3.2
Date: Thu, 25 Oct 2018 16:46:58 +0000
Message-ID: <49110.c433124375@nixpkgs.nixlore.dev>
In-Reply-To: <49110@nixpkgs.nixlore.dev>
References: <49110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49110#issuecomment-433124375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49110&attempt_id=45d6de72-ad96-4718-a24f-5eb70f481b59)

Attempted: grafana

Partial log (click to expand)
```
github.com/grafana/grafana/vendor/github.com/aws/aws-sdk-go/service/ec2/ec2iface
github.com/grafana/grafana/pkg/services/sqlstore/migrator
github.com/grafana/grafana/pkg/registry
github.com/grafana/grafana/pkg/services/search
github.com/grafana/grafana/pkg/services/dashboards
github.com/grafana/grafana/pkg/plugins
github.com/grafana/grafana/pkg/metrics
github.com/grafana/grafana/pkg/tsdb/cloudwatch
builder for '/nix/store/8srra9gwkpph7zlgqdanlckb6j05qpn2-grafana-5.3.2.drv' failed with exit code 45
error: build of '/nix/store/8srra9gwkpph7zlgqdanlckb6j05qpn2-grafana-5.3.2.drv' failed
```
