From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix idris gcc builds on darwin and disable broken package
Date: Sun, 09 Sep 2018 03:08:29 +0000
Message-ID: <46410.c419687418@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410#issuecomment-419687418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46410&attempt_id=24bf4dec-6024-451b-ba24-bcaccc353ac6)

Attempted: idrisPackages.lens

Partial log (click to expand)
```
these paths will be fetched (2.55 MiB download, 6.71 MiB unpacked):
  /nix/store/6l52w1xcc977qn3gp5mjnavz285m2n0y-idris-prelude-1.3.0
  /nix/store/p2c09fga1asn2k9rp7g1b5bhiw45c36y-idris-base-1.3.0
  /nix/store/w6xvy9akkbvqvylydq7nnf33gm7wjcrl-idris-lens-2017-09-25
  /nix/store/x89hmvzf559a184i1sihg1hvlwj6gwjy-idris-bifunctors-2017-02-07
copying path '/nix/store/6l52w1xcc977qn3gp5mjnavz285m2n0y-idris-prelude-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p2c09fga1asn2k9rp7g1b5bhiw45c36y-idris-base-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x89hmvzf559a184i1sihg1hvlwj6gwjy-idris-bifunctors-2017-02-07' from 'https://cache.nixos.org'...
copying path '/nix/store/w6xvy9akkbvqvylydq7nnf33gm7wjcrl-idris-lens-2017-09-25' from 'https://cache.nixos.org'...
/nix/store/w6xvy9akkbvqvylydq7nnf33gm7wjcrl-idris-lens-2017-09-25
```
