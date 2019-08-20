From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.libcloud: 2.4.0 -> 2.5.0
Date: Tue, 20 Aug 2019 19:50:05 +0000
Message-ID: <67046.r277400453@nixpkgs.nixlore.dev>
In-Reply-To: <67046@nixpkgs.nixlore.dev>
References: <67046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67046#pullrequestreview-277400453
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 package broken on master)
diff LGTM

```
[7 built (1 failed), 39 copied (120.9 MiB), 17.4 MiB DL]
error: build of '/nix/store/x4pzbszjk9h37zwnw29mp4sl6qndj70z-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67046
1 package failed to build:
nixops_1_6_1

6 package were build:
fdroidserver kargo nixops nixopsUnstable python27Packages.libcloud python37Packages.libcloud
```
I have a fix for nixops, but the PR is WIP #63612

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
