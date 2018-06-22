From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: supports darwin
Date: Fri, 22 Jun 2018 06:08:25 +0000
Message-ID: <42360.c399330737@nixpkgs.nixlore.dev>
In-Reply-To: <42360@nixpkgs.nixlore.dev>
References: <42360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42360#issuecomment-399330737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42360&attempt_id=26fc15f6-ed20-47d3-8f2c-7b93c11d9113)

The following builds were skipped because they don't evaluate on x86_64-darwin: influxdb

Partial log (click to expand)
```
Cannot nix-instantiate `influxdb' because:
[31;1merror:[0m access to path '/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/default.nix' is forbidden in restricted mode

```
