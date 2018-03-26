From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Mon, 26 Mar 2018 12:35:23 +0000
Message-ID: <37861.c376150334@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#issuecomment-376150334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37861&attempt_id=9b522c8a-a94e-448e-bfe1-ecba1721182e)

Attempted: terraform

Partial log (click to expand)
```
these paths will be fetched (15.29 MiB download, 120.41 MiB unpacked):
  /nix/store/gkslmhs5s0mx137xxn2f69157vfnzwqs-terraform-0.11.4-bin
copying path '/nix/store/gkslmhs5s0mx137xxn2f69157vfnzwqs-terraform-0.11.4-bin' from 'https://cache.nixos.org'...
/nix/store/gkslmhs5s0mx137xxn2f69157vfnzwqs-terraform-0.11.4-bin
```
