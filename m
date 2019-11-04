From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.wurlitzer: 1.0.3 -> 2.0.0
Date: Mon, 04 Nov 2019 16:35:54 +0000
Message-ID: <72652.r311198862@nixpkgs.nixlore.dev>
In-Reply-To: <72652@nixpkgs.nixlore.dev>
References: <72652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72652#pullrequestreview-311198862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are broken on master)
diff LGTM

```
[5 built (3 failed), 25 copied (206.3 MiB), 52.0 MiB DL]
error: build of '/nix/store/i7by5sazwp02d7d81vcnxkjjxri0qjp4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72652
4 package failed to build:
python27Packages.spyder-kernels python27Packages.wurlitzer spyder python38Packages.spyder

4 package were build:
python37Packages.spyder-kernels python37Packages.wurlitzer python38Packages.spyder-kernels python38Packages.wurlitzer
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
