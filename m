From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fire: 0.1.3 -> 0.2.1
Date: Wed, 28 Aug 2019 18:10:02 +0000
Message-ID: <67571.r281010590@nixpkgs.nixlore.dev>
In-Reply-To: <67571@nixpkgs.nixlore.dev>
References: <67571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67571#pullrequestreview-281010590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Odd, I was able to run the tests without needing the enum module

`nix-review` passes on NixOS
diff LGTM (Although, it should apply Isix's fixes)
leaf package

```
[4 built, 15 copied (10.3 MiB), 1.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67571
2 package were build:
python27Packages.fire python37Packages.fire
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
