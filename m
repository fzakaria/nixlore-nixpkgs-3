From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb module: collectd.port is now called bind-address
Date: Tue, 08 Aug 2017 10:48:31 +0000
Message-ID: <27978.c320920328@nixpkgs.nixlore.dev>
In-Reply-To: <27978@nixpkgs.nixlore.dev>
References: <27978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27978#issuecomment-320920328
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does but due to the fact that the port is default the behavior will not change. this is mostly for reference when you want to re-configure the service to listen on a different port.
