From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.asn1crypto: 1.2.0 -> 1.3.0
Date: Tue, 07 Jan 2020 18:15:26 +0000
Message-ID: <77193.r339414046@nixpkgs.nixlore.dev>
In-Reply-To: <77193@nixpkgs.nixlore.dev>
References: <77193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77193#pullrequestreview-339414046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failure seems to be related to python3Packages.pyopenssl
```
[21 built (1 failed), 77 copied (331.0 MiB), 77.1 MiB DL]
error: build of '/nix/store/rwn2mg2pvmmq7fcb99zps4s0q0cb1g9a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77193
1 package failed to build:
home-assistant

17 package built:
fdroidserver ledger-autosync python27Packages.androguard python27Packages.asn1crypto python27Packages.oscrypto python27Packages.snowflake-connector-python python27Packages.snowflake-sqlalchemy python37Packages.androguard python37Packages.asn1crypto python37Packages.oscrypto python37Packages.snowflake-connector-python python37Packages.snowflake-sqlalchemy python38Packages.androguard python38Packages.asn1crypto python38Packages.oscrypto python38Packages.snowflake-connector-python python38Packages.snowflake-sqlalchemy
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
