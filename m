From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Thu, 21 Jun 2018 22:39:25 +0000
Message-ID: <42348.c399265254@nixpkgs.nixlore.dev>
In-Reply-To: <42348@nixpkgs.nixlore.dev>
References: <42348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42348#issuecomment-399265254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42348&attempt_id=9f1c7c2f-59c3-4081-9ff5-2b9779deec74)

The following builds were skipped because they don't evaluate on x86_64-darwin: rustc

Partial log (click to expand)
```
Cannot nix-instantiate `rustc' because:
[31;1merror:[0m access to path '/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/default.nix' is forbidden in restricted mode

```
