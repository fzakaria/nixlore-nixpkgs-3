From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: 3.6.0-beta5 -> 3.6.0-rc1
Date: Thu, 19 Dec 2019 08:15:30 +0000
Message-ID: <75924.r334465182@nixpkgs.nixlore.dev>
In-Reply-To: <75924@nixpkgs.nixlore.dev>
References: <75924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75924#pullrequestreview-334465182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

weird that nothing built on nix-review
```
Nothing changed
https://github.com/NixOS/nixpkgs/pull/75924
$ nix-shell /home/jon/.cache/nix-review/pr-75924/shell.nix
```
but it did build fine:
```
[nix-shell:/home/jon/.cache/nix-review/pr-75924]$ nix-build ./nixpkgs/ -A androidStudioPackages.beta
these derivations will be built:
  /nix/store/hb6c0x77cmd27c3bjj73bbk6yfvbyks3-android-studio-beta-3.6.0.18.drv
these paths will be fetched (641.72 MiB download, 1376.82 MiB unpacked):
  /nix/store/l2fwk8gsnkmaijbr0q31mscalpacd8pm-android-studio-beta-3.6.0.18-unwrapped
copying path '/nix/store/l2fwk8gsnkmaijbr0q31mscalpacd8pm-android-studio-beta-3.6.0.18-unwrapped' from 'https://cache.nixos.org'...
building '/nix/store/hb6c0x77cmd27c3bjj73bbk6yfvbyks3-android-studio-beta-3.6.0.18.drv'...
/nix/store/jnfc66dj9n583jjlrl4kvbnqzkj46brs-android-studio-beta-3.6.0.18
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
