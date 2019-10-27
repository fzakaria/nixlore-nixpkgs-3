From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpyc: enable tests
Date: Sun, 27 Oct 2019 18:46:13 +0000
Message-ID: <71003.r307588330@nixpkgs.nixlore.dev>
In-Reply-To: <71003@nixpkgs.nixlore.dev>
References: <71003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71003#pullrequestreview-307588330
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 failures on master)
diff LGTM

```
[0 built (2 failed)]
error: build of '/nix/store/w87lwcd2knpja4xxvsg27fld8bqclw4x-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71003
2 package failed to build:
flexget python38Packages.rpyc

2 package were build:
python27Packages.rpyc python37Packages.rpyc
```
thanks for enabling tests! :)

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
