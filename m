From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasttext: 0.2.0 -> 0.9.1
Date: Thu, 11 Jul 2019 21:27:44 +0000
Message-ID: <64639.r260963663@nixpkgs.nixlore.dev>
In-Reply-To: <64639@nixpkgs.nixlore.dev>
References: <64639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64639#pullrequestreview-260963663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review pr 64639` passes on NixOS
diff LGTM
binary works

```
$ nix path-info -Sh ./results/fasttext
/nix/store/a3n85z82jl2mxskd73gv6ky9w7s5qxgr-fasttext-0.9.1        34.1M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
