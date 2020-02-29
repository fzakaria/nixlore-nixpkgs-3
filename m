From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.7 -> 1.1.8
Date: Sat, 29 Feb 2020 00:28:35 +0000
Message-ID: <81120.r366756279@nixpkgs.nixlore.dev>
In-Reply-To: <81120@nixpkgs.nixlore.dev>
References: <81120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81120#pullrequestreview-366756279
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but could use some love

failures are broken on master
```
[2 built (1 failed), 40 copied (44.8 MiB), 13.6 MiB DL]
error: build of '/nix/store/08p3ijgxqk0jf0vpmvzx3p89whcqj5iy-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81120
2 package failed to build:
autofs5 sssd

1 package built:
nss_wrapper
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
