From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.elasticsearch: 7.6.0 -> 7.7.0
Date: Thu, 28 May 2020 21:57:04 +0000
Message-ID: <88964.r420521465@nixpkgs.nixlore.dev>
In-Reply-To: <88964@nixpkgs.nixlore.dev>
References: <88964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88964#pullrequestreview-420521465
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88964
1 package failed to build:
python37Packages.mailman-web

12 packages built:
elasticsearch-curator mailman-web python27Packages.elasticsearch python27Packages.elasticsearchdsl python27Packages.flask_elastic python37Packages.elasticsearch python37Packages.elasticsearchdsl python37Packages.flask_elastic python37Packages.hyperkitty python38Packages.elasticsearch python38Packages.elasticsearchdsl python38Packages.flask_elastic
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
