From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.jsonlines: init at 1.2.0
Date: Tue, 22 Oct 2019 21:27:16 +0000
Message-ID: <71705.r305518669@nixpkgs.nixlore.dev>
In-Reply-To: <71705@nixpkgs.nixlore.dev>
References: <71705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71705#pullrequestreview-305518669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (python38Packages.pytest is broken on master)
diff LGTM
tests run

```
[4 built (1 failed), 105 copied (47.0 MiB), 13.8 MiB DL]
error: build of '/nix/store/57d9l07s5yks5anwr9w4nxd859cb8crm-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71705
1 package failed to build:
python38Packages.jsonlines

2 package were build:
python27Packages.jsonlines python37Packages.jsonlines
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
