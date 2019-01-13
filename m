From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: Declarative grafana configuration
Date: Sun, 13 Jan 2019 12:47:34 +0000
Message-ID: <50514.c453826899@nixpkgs.nixlore.dev>
In-Reply-To: <50514@nixpkgs.nixlore.dev>
References: <50514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50514#issuecomment-453826899
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp you can try using https://github.com/NixOS/nixpkgs/pull/53874 and just commit your dashboard JSON files to your config repository.

I suggest instead of modeling dashboards in nix using either grafana jsonet [1] or grafanalib [2] to create JSONs. 

[1] https://github.com/grafana/jsonnet-libs
[2] https://github.com/weaveworks/grafanalib
