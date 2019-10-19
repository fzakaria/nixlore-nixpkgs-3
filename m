From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geographiclib: init at 1.50
Date: Sat, 19 Oct 2019 02:16:34 +0000
Message-ID: <71350.r304191037@nixpkgs.nixlore.dev>
In-Reply-To: <71350@nixpkgs.nixlore.dev>
References: <71350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71350#pullrequestreview-304191037
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
outputs LGTM

```
[5 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71350
3 package were build:
python27Packages.geographiclib python37Packages.geographiclib python38Packages.geographiclib
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71350]$ nix path-info -Sh ./results/python37Packages.geographiclib
/nix/store/rxm8wf4fydlj6p73y2hmq9mp8cblb68i-python3.7-geographiclib-1.50          96.2M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
