From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib headers are not linked in ~/.nix-profile/include.
Date: Fri, 27 Jul 2018 16:59:47 +0000
Message-ID: <44144.c408478854@nixpkgs.nixlore.dev>
In-Reply-To: <44144@nixpkgs.nixlore.dev>
References: <44144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44144#issuecomment-408478854
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to run this in a nix-shell:
```
nix-shell '<nixpkgs>' -A haskellPackages.digest
```
