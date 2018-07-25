From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Get rid off `crossAttrs`, and `makeStdenvCross`
Date: Wed, 25 Jul 2018 00:15:04 +0000
Message-ID: <44068.c407592180@nixpkgs.nixlore.dev>
In-Reply-To: <44068@nixpkgs.nixlore.dev>
References: <44068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44068#issuecomment-407592180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44068&attempt_id=4d9d16d6-25ad-4e87-a455-2599b22c2c08)

Attempted: elfutils, flex, stdenv

Partial log (click to expand)
```
these paths will be fetched (0.92 MiB download, 5.02 MiB unpacked):
  /nix/store/dl8m39991aaclj5lp8aakl42xzpf9qnz-flex-2.6.4
  /nix/store/g8xmj96pi3843i336myp558sw636gilf-elfutils-0.173
  /nix/store/nzb7mk5b7p09438iyzhs3x6pnil07bvj-hook
copying path '/nix/store/nzb7mk5b7p09438iyzhs3x6pnil07bvj-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/dl8m39991aaclj5lp8aakl42xzpf9qnz-flex-2.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/g8xmj96pi3843i336myp558sw636gilf-elfutils-0.173' from 'https://cache.nixos.org'...
/nix/store/g8xmj96pi3843i336myp558sw636gilf-elfutils-0.173
/nix/store/dl8m39991aaclj5lp8aakl42xzpf9qnz-flex-2.6.4
/nix/store/mh8ibysaxf1dn3c4yy03xgpj0n1lhs65-stdenv-linux
```
