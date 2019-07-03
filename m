From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: 1.8.3 -> 1.8.6 (security release)
Date: Wed, 03 Jul 2019 21:07:26 +0000
Message-ID: <64265.r257735619@nixpkgs.nixlore.dev>
In-Reply-To: <64265@nixpkgs.nixlore.dev>
References: <64265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64265#pullrequestreview-257735619
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64265` passes on NixOS
diff LGTM :)
binary works

```
[3 built, 1 copied (0.1 MiB), 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64265
1 package were build:
rdesktop
```
```
./results/rdesktop/bin/rdesktop -help
rdesktop: A Remote Desktop Protocol client.
Version 1.8.6. Copyright (C) 1999-2011 Matthew Chapman et al.
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
