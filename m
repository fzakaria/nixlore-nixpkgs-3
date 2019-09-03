From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.3.4 -> 6.3.5
Date: Tue, 03 Sep 2019 16:04:53 +0000
Message-ID: <67938.c527526083@nixpkgs.nixlore.dev>
In-Reply-To: <67938@nixpkgs.nixlore.dev>
References: <67938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67938#issuecomment-527526083
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz You forgot to bump the version in the backport commit. On stable 19.03, I get
```
hash mismatch in fixed-output derivation '/nix/store/ivh7bd3pjsad42iiiaikpdhdh1lkzcsd-grafana-6.3.4.linux-amd64.tar.gz':
  wanted: sha256:1rw2ws610ba2vl5kv3yay8s69xkqzisrl6q27zxa5kj48khvy101
  got:    sha256:0lhfy3crwis6464icxq0h3hgxvk2dgk6w7k6z2mmaxqm0j15scc8
cannot build derivation '/nix/store/2r74g0llbmbcxvv6a0icylz4d3726zsy-grafana-6.3.4.drv': 1 dependencies couldn't be built
```
