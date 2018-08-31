From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perl: Text-Unaccent: fixup build
Date: Fri, 31 Aug 2018 10:22:39 +0000
Message-ID: <45768.c417621759@nixpkgs.nixlore.dev>
In-Reply-To: <45768@nixpkgs.nixlore.dev>
References: <45768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45768#issuecomment-417621759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45768&attempt_id=590f4964-fa4d-4b91-b8b0-1b75fa197bf7)

The following builds were skipped because they don't evaluate on x86_64-linux: perlPackages.TextUnaccent

Partial log (click to expand)
```
Cannot nix-instantiate `perlPackages.TextUnaccent' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
