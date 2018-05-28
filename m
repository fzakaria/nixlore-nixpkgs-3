From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 12:53:23 +0000
Message-ID: <41031.c392519402@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392519402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=29823d1b-bdaf-48c2-88e3-d0fa5218066c)

The following builds were skipped because they don't evaluate on aarch64-linux: wiregard-tools

Partial log (click to expand)
```
Cannot nix-instantiate `wiregard-tools' because:
[31;1merror:[0m attribute 'wiregard-tools' in selection path 'wiregard-tools' not found

```
