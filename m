From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.picos: 1.2.0 -> 2.0
Date: Tue, 10 Mar 2020 17:23:58 +0000
Message-ID: <81971.r372166104@nixpkgs.nixlore.dev>
In-Reply-To: <81971@nixpkgs.nixlore.dev>
References: <81971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81971#pullrequestreview-372166104
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

not sure if a regression, but:

```
[2 built (2 failed), 7 copied (49.4 MiB), 9.3 MiB DL]
error: build of '/nix/store/6vb1hyn27iawpl9kqdr7az4dydr1965j-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81971
2 package failed to build:
python37Packages.picos python38Packages.picos

1 package built:
python27Packages.picos
```
