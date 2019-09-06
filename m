From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.libcloud: 2.5.0 -> 2.6.0
Date: Fri, 06 Sep 2019 06:38:34 +0000
Message-ID: <68169.r284678825@nixpkgs.nixlore.dev>
In-Reply-To: <68169@nixpkgs.nixlore.dev>
References: <68169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68169#pullrequestreview-284678825
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (nixops_1_6_1 is broken on master)
diff LGTM
executables in other packages still seem to work

```
[7 built (1 failed), 74 copied (240.6 MiB), 37.9 MiB DL]
error: build of '/nix/store/yyk2cbar3ljrih02n25wl3xi283h5jp2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/68169
1 package failed to build:
nixops_1_6_1

6 package were build:
fdroidserver kargo nixops nixopsUnstable python27Packages.libcloud python37Packages.libcloud
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
