From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 14:24:07 +0000
Message-ID: <47222.c423820291@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423820291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=f144e42e-2e47-4f5b-8057-a1a862d44a6b)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/77qz9i4a14b1cps07qd97pn8ym41b4gq-auto-patchelf-hook.drv
these paths will be fetched (0.27 MiB download, 5.24 MiB unpacked):
  /nix/store/vrmrbs2bdll8b9qf6zfg7lnm2ppwbny2-file-5.34
copying path '/nix/store/vrmrbs2bdll8b9qf6zfg7lnm2ppwbny2-file-5.34' from 'https://cache.nixos.org'...
building '/nix/store/77qz9i4a14b1cps07qd97pn8ym41b4gq-auto-patchelf-hook.drv'...
/nix/store/rj1vbnv4g2gr12ji26ckn9pmrbvcj00s-auto-patchelf-hook
```
