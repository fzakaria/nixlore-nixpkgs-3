From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 20:53:01 +0000
Message-ID: <47222.c423847064@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423847064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=ade53bec-a812-4b7d-8d2f-3e6d960b7cf0)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/1yn3fr48rhssv1jxb5lq77hlwscls91q-auto-patchelf-hook.drv
these paths will be fetched (0.46 MiB download, 1.99 MiB unpacked):
  /nix/store/kw3mm7s20416m26xp7i60qp0v9rwpdxj-stdenv-linux
  /nix/store/zdadpaj5z8k9ifkgsc16yvfjn4wdv0r2-gawk-4.2.1
copying path '/nix/store/zdadpaj5z8k9ifkgsc16yvfjn4wdv0r2-gawk-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kw3mm7s20416m26xp7i60qp0v9rwpdxj-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/1yn3fr48rhssv1jxb5lq77hlwscls91q-auto-patchelf-hook.drv'...
/nix/store/5ixz5zy2csy1xfydpd62w5fn27sd4ip2-auto-patchelf-hook
```
