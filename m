From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.0.2 -> 5.1.1
Date: Sun, 27 Oct 2019 23:12:04 +0000
Message-ID: <72120.r307600952@nixpkgs.nixlore.dev>
In-Reply-To: <72120@nixpkgs.nixlore.dev>
References: <72120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72120#pullrequestreview-307600952
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
executable seems to work (didn't really do much testing)

```
[16 built, 1 copied (0.0 MiB), 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/72120
1 package were build:
swift
```

it's a big boy
```
[nix-shell:/home/jon/.cache/nix-review/pr-72120]$ nix path-info -Sh ./results/swift
/nix/store/pyq15ga5rd4v6b9mv8nihi4bwnc5wha8-swift-5.1.1    1.3G
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
