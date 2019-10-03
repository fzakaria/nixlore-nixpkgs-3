From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: use autoPatchelfHook, use wrapGAppsHook
Date: Thu, 03 Oct 2019 16:05:43 +0000
Message-ID: <70329.r296982602@nixpkgs.nixlore.dev>
In-Reply-To: <70329@nixpkgs.nixlore.dev>
References: <70329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70329#pullrequestreview-296982602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passe on NixOS
diff LGTM
opera works (been a long time since I've seen it, lol)
leaf package

```
[3 built, 3 copied (0.8 MiB), 0.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70329
1 package were build:
opera
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-70329]$ nix path-info -Sh ./results/opera
/nix/store/9ccgc09y2491dxxcdf235zjzk1k5zrx8-opera-62.0.3331.43   526.7M
[09:05:10] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/vhw3d97k09y1hbq5fcgz962pwddflpqk-opera-62.0.3331.43   522.2M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
