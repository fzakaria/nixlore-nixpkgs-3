From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgbob: fix build
Date: Tue, 01 Oct 2019 17:12:52 +0000
Message-ID: <70159.r295758642@nixpkgs.nixlore.dev>
In-Reply-To: <70159@nixpkgs.nixlore.dev>
References: <70159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70159#pullrequestreview-295758642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (no releases tagged on GitHub :( )
executable works

```
[4 built, 4 copied (516.3 MiB), 186.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70159
1 package were build:
svgbob
```
```
[nix-shell:~/.cache/nix-review/pr-70159]$ nix path-info -Sh ./results/svgbob
/nix/store/rpw4859ncxi5933aqkgjhrqd6wm1lxqq-svgbob-0.4.2          28.3M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
