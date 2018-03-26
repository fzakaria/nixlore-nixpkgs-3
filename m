From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Mon, 26 Mar 2018 12:35:17 +0000
Message-ID: <37861.c376150301@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#issuecomment-376150301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37861&attempt_id=0fc3bb62-c210-43a8-8175-de434283af73)

Attempted: terraform

Partial log (click to expand)
```
these paths will be fetched (11.78 MiB download, 83.02 MiB unpacked):
  /nix/store/svg985ny0x19lhvz8r448vsbrqd16hcw-terraform-0.11.4-bin
copying path '/nix/store/svg985ny0x19lhvz8r448vsbrqd16hcw-terraform-0.11.4-bin' from 'https://cache.nixos.org'...
/nix/store/svg985ny0x19lhvz8r448vsbrqd16hcw-terraform-0.11.4-bin
```
