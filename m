From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bchunk: 1.2.0 -> 1.2.2
Date: Mon, 13 Nov 2017 23:58:27 +0000
Message-ID: <31634.r76291613@nixpkgs.nixlore.dev>
In-Reply-To: <31634@nixpkgs.nixlore.dev>
References: <31634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31634#pullrequestreview-76291613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/1ynccc19mqfaicy517n8lawapvv1fyrs-bchunk-1.2.2.tar.gz.drv
  /nix/store/wxrjpcyq5i02dwk5xb023f6h12b75z7d-bchunk-1.2.2.drv
error: derivation '/nix/store/1ynccc19mqfaicy517n8lawapvv1fyrs-bchunk-1.2.2.tar.gz.drv' requested impure path '/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation', but it was not in allowed-impure-host-deps
```
