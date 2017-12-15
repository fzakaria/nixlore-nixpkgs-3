From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: 0.9 -> perkeep 20170505
Date: Fri, 15 Dec 2017 13:02:39 +0000
Message-ID: <32697.r83801952@nixpkgs.nixlore.dev>
In-Reply-To: <32697@nixpkgs.nixlore.dev>
References: <32697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32697#pullrequestreview-83801952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
ok  	cmd/trace	0.073s
ok  	cmd/vendor/golang.org/x/arch/arm/armasm	0.737s
ok  	cmd/vendor/golang.org/x/arch/ppc64/ppc64asm	0.096s
ok  	cmd/vendor/golang.org/x/arch/x86/x86asm	0.725s
ok  	cmd/vet	10.565s
ok  	cmd/vet/internal/cfg	0.079s
2017/12/15 13:02:37 Failed: exit status 1
builder for '/nix/store/cx3p2q3vpw5n8y9w71piavvkmhqrii6c-go-1.8.5.drv' failed with exit code 1
cannot build derivation '/nix/store/xsv3lsgzgscckwn75r86w34lm6ainix8-perkeep-20170505.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xsv3lsgzgscckwn75r86w34lm6ainix8-perkeep-20170505.drv' failed
```
