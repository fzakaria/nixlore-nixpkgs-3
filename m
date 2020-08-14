From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchRepoProject: add manifestName parameter
Date: Fri, 14 Aug 2020 05:01:15 +0000
Message-ID: <68524.c673884406@nixpkgs.nixlore.dev>
In-Reply-To: <68524@nixpkgs.nixlore.dev>
References: <68524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68524#issuecomment-673884406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM.
> Tested on NixOS: option works as expected.
> 
> Tried to `nix-review`, but [not much comes out of it](https://github.com/Mic92/nixpkgs-review/issues/122) (my understanding is that the package does not have dependencies in the current branch - @nspin can you rebase please?).

You can try to change a checksum of some package to trigger an actual rebuild and test if the checksum is still the same.
