From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugseverywhere: removing, abandoned
Date: Thu, 28 Nov 2019 07:53:46 +0000
Message-ID: <74441.r324104100@nixpkgs.nixlore.dev>
In-Reply-To: <74441@nixpkgs.nixlore.dev>
References: <74441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74441#pullrequestreview-324104100
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, it was a leaf package

```
$ nix-env -f /home/jon/.cache/nix-review/pr-74441/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing changed
https://github.com/NixOS/nixpkgs/pull/74441
$ nix-shell /home/jon/.cache/nix-review/pr-74441/shell.nix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
