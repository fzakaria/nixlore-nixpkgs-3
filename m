From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vega: build fix
Date: Wed, 22 Jan 2020 08:53:28 +0000
Message-ID: <78254.r346423900@nixpkgs.nixlore.dev>
In-Reply-To: <78254@nixpkgs.nixlore.dev>
References: <78254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78254#pullrequestreview-346423900
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff/commit LGTM
in fact fixes build

```
[4 built, 29 copied (58.0 MiB), 9.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/78254
3 package built:
python27Packages.vega python37Packages.vega python38Packages.vega
```

I upstreamed the proper fix for this: https://github.com/vega/ipyvega/pull/157

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
