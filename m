From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.elasticsearch: 7.1.0 -> 7.6.0
Date: Tue, 12 May 2020 18:45:47 +0000
Message-ID: <87310.r410325152@nixpkgs.nixlore.dev>
In-Reply-To: <87310@nixpkgs.nixlore.dev>
References: <87310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87310#pullrequestreview-410325152
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87310
1 package marked as broken and skipped:
python37Packages.mailman-web

1 package failed to build:
elasticsearch-curator

11 packages built:
mailman-web python27Packages.elasticsearch python27Packages.elasticsearchdsl python27Packages.flask_elastic python37Packages.elasticsearch python37Packages.elasticsearchdsl python37Packages.flask_elastic python37Packages.hyperkitty python38Packages.elasticsearch python38Packages.elasticsearchdsl python38Packages.flask_elastic
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
