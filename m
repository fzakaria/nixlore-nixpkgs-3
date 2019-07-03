From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: 2.5 -> 2.6
Date: Wed, 03 Jul 2019 02:25:48 +0000
Message-ID: <64216.r257233320@nixpkgs.nixlore.dev>
In-Reply-To: <64216@nixpkgs.nixlore.dev>
References: <64216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64216#pullrequestreview-257233320
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64216` passes
diff LGTM
binary works

```
[4 built, 10 copied (35.0 MiB), 8.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64216
2 package were build:
passExtensions.pass-tomb tomb
```
```
./results/tomb/bin/tomb --help
  Tomb 2.6 - a strong and gentle undertaker for your secrets
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
