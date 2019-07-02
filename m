From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.yamllint: 1.15.0 -> 1.16.0
Date: Tue, 02 Jul 2019 23:22:51 +0000
Message-ID: <64169.r257196022@nixpkgs.nixlore.dev>
In-Reply-To: <64169@nixpkgs.nixlore.dev>
References: <64169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64169#pullrequestreview-257196022
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64169` passed
diff LGTM

```
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/jon/.cache/nix-review/pr-64169-1/build.nix
https://github.com/NixOS/nixpkgs/pull/64169
2 package were build:
python27Packages.yamllint python37Packages.yamllint
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
