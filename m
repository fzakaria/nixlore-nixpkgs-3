From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Mon, 26 Mar 2018 12:35:21 +0000
Message-ID: <37861.c376150320@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#issuecomment-376150320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37861&attempt_id=668d0d40-8e7d-497b-b69b-cb02f343688e)

Attempted: terraform

Partial log (click to expand)
```
these paths will be fetched (10.81 MiB download, 78.79 MiB unpacked):
  /nix/store/68vzgjqk26vhy271wr6j9hw3gw1bqqz6-terraform-0.11.4-bin
  /nix/store/vqlb5ygj34c40lr7hcsg3kgnq6pyki8p-iana-etc-20180108
copying path '/nix/store/vqlb5ygj34c40lr7hcsg3kgnq6pyki8p-iana-etc-20180108' from 'https://cache.nixos.org'...
copying path '/nix/store/68vzgjqk26vhy271wr6j9hw3gw1bqqz6-terraform-0.11.4-bin' from 'https://cache.nixos.org'...
/nix/store/68vzgjqk26vhy271wr6j9hw3gw1bqqz6-terraform-0.11.4-bin
```
