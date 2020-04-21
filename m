From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Tue, 21 Apr 2020 00:28:18 +0000
Message-ID: <83253.c616879514@nixpkgs.nixlore.dev>
In-Reply-To: <83253@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#issuecomment-616879514
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased - everything still passes with 
```
nix-build -A lnd -A perkeep -A openshift -A packr -A consul -A scaleway-cli -A prometheus-varnish-exporter -A curlie -A grpcui -A ipfs -A nomad -A gobetween -A cockroachdb -A gotestsum -A magnetico -A tendermint -A cri-o default.nix
```
