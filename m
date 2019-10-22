From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop, kdev-php, kdev-python: 5.4.2 -> 5.4.3
Date: Tue, 22 Oct 2019 16:38:17 +0000
Message-ID: <71603.r305349805@nixpkgs.nixlore.dev>
In-Reply-To: <71603@nixpkgs.nixlore.dev>
References: <71603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71603#pullrequestreview-305349805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
kdevelop gui launches fine

```
[7 built (1 failed), 13 copied (913.5 MiB), 158.7 MiB DL]
error: build of '/nix/store/vx081nr5z72696fclczrl3hv9c6y9sw6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71603
4 package were build:
kdev-php kdev-python kdevelop kdevelop-unwrapped
```
I did see this, not sure if normal:
```
kf5.kdbusaddons: Can not find 'kdeinit5' executable at  .... # my $PATH
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
