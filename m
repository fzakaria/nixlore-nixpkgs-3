From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseofwar,curseofwar-sdl: init at 1.2.0
Date: Thu, 04 Jul 2019 16:18:56 +0000
Message-ID: <64304.r258119494@nixpkgs.nixlore.dev>
In-Reply-To: <64304@nixpkgs.nixlore.dev>
References: <64304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64304#pullrequestreview-258119494
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64304` passes on NixOS
diff LGTM
both binaries/games work

```
[5 built, 1 copied (0.2 MiB), 0.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64304
2 package were build:
curseofwar curseofwar-sdl
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-64304]$ nix path-info -Sh ./results/curseofwar/
/nix/store/g8rhbfz7jc3s517nvlk4vlp088i85pv6-curseofwar-1.2.0      30.2M

[nix-shell:/home/jon/.cache/nix-review/pr-64304]$ nix path-info -Sh ./results/curseofwar-sdl/
/nix/store/y31knd0zbkjign97cqvz7wwsqmckp1aw-curseofwar-1.2.0      79.3M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
