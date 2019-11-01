From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add package for pkgdiff
Date: Fri, 01 Nov 2019 20:46:39 +0000
Message-ID: <72312.r310687948@nixpkgs.nixlore.dev>
In-Reply-To: <72312@nixpkgs.nixlore.dev>
References: <72312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72312#pullrequestreview-310687948
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
[3 built, 1 copied (0.5 MiB), 0.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/72312
1 package were build:
pkgdiff
```
```
[nix-shell:~/.cache/nix-review/pr-72312]$ nix path-info -Sh ./results/pkgdiff
/nix/store/rj3zpplhxl7y5bi4girp3z0ykggjyh3a-pkgdiff-1.7.2         81.5M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
