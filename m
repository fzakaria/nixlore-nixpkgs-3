From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 20:53:01 +0000
Message-ID: <47222.c423847065@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423847065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=66779ad4-3e16-4b55-bc09-6d6421484e2d)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/sfd27pprlcqhqldavn97mli6bhrqnhvy-auto-patchelf-hook.drv
building '/nix/store/sfd27pprlcqhqldavn97mli6bhrqnhvy-auto-patchelf-hook.drv'...
/nix/store/ccpqxdwcf0xq1l8wv7r4sg7vlmya1pdd-auto-patchelf-hook
```
