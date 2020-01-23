From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/nginx-exporter: Add nginx dependency
Date: Thu, 23 Jan 2020 16:58:18 +0000
Message-ID: <78364.c577772572@nixpkgs.nixlore.dev>
In-Reply-To: <78364@nixpkgs.nixlore.dev>
References: <78364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78364#issuecomment-577772572
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since adc5ae70bf4fa21133425d65767874706e03232f the dependency is already added if the nginx module is enabled on the same host (see [exporters.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/exporters.nix#L218-L220)).

Is there an issue with this, that led to your proposed change?
