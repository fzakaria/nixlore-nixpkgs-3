From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bloat: 0.8.3 -> 0.9.0
Date: Sat, 12 Oct 2019 01:46:43 +0000
Message-ID: <70902.r300978585@nixpkgs.nixlore.dev>
In-Reply-To: <70902@nixpkgs.nixlore.dev>
References: <70902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70902#pullrequestreview-300978585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable works

```
[4 built, 3 copied (516.2 MiB), 186.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70902
1 package were build:
cargo-bloat
```

```
[nix-shell:/home/jon/.cache/nix-review/pr-70902]$ nix path-info -Sh ./results/cargo-bloat
/nix/store/lb151ca914jfb9yxlyq2dk3ig4li7hzk-cargo-bloat-0.9.0     27.5M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
