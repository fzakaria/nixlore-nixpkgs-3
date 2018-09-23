From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 14:24:03 +0000
Message-ID: <47222.c423820285@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423820285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=ca0b9204-b21f-44ce-a44d-5dbe2f9c0623)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/lmiihhfxffmbmrfjz5p3yl3k3ps7njpf-auto-patchelf-hook.drv
these paths will be fetched (0.27 MiB download, 5.26 MiB unpacked):
  /nix/store/hnkii4sq1g48k5wq5d479wddw8pj844j-file-5.34
copying path '/nix/store/hnkii4sq1g48k5wq5d479wddw8pj844j-file-5.34' from 'https://cache.nixos.org'...
building '/nix/store/lmiihhfxffmbmrfjz5p3yl3k3ps7njpf-auto-patchelf-hook.drv'...
/nix/store/06kjp7k4dcl03rs5rimzlq3y9vapjwg9-auto-patchelf-hook
```
