From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Sat, 19 Oct 2019 02:11:42 +0000
Message-ID: <71288.r304190867@nixpkgs.nixlore.dev>
In-Reply-To: <71288@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#pullrequestreview-304190867
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
https://github.com/NixOS/nixpkgs/pull/71288
3 package were build:
python27Packages.cocotb python37Packages.cocotb python38Packages.cocotb
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71288-1]$ nix path-info -Sh ./results/python37Packages.cocotb
/nix/store/58fll0a5dwag12is7sbjhgz5wlzfh94h-python3.7-cocotb-1.2.0        98.1M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
