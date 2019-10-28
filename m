From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotgun: init at 2.2.0
Date: Mon, 28 Oct 2019 05:43:53 +0000
Message-ID: <72100.r307649426@nixpkgs.nixlore.dev>
In-Reply-To: <72100@nixpkgs.nixlore.dev>
References: <72100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72100#pullrequestreview-307649426
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work (took a screenshot)

```
[4 built, 1 copied, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/72100
1 package were build:
shotgun
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-72100]$ nix path-info -Sh ./results/shotgun
/nix/store/mp4km7ymd4424z69yc3f8g7wcmgipswk-shotgun-2.2.0         31.7M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
