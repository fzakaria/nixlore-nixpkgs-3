From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Wed, 04 Sep 2019 01:39:14 +0000
Message-ID: <68014.r283339007@nixpkgs.nixlore.dev>
In-Reply-To: <68014@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#pullrequestreview-283339007
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (Although should squash all changes to a single commit)
leaf package

```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68014
1 package were build:
mkldnn
```
```
[nix-shell:~/.cache/nix-review/pr-68014-1]$ nix path-info -Sh ./results/mkldnn
/nix/store/r22kq0jvvxgndcyywvddgcm7sfc2cq4n-mkldnn-1.0.2          48.8M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
