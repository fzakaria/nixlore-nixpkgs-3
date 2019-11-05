From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvchecker: 1.4.4 -> 1.5
Date: Tue, 05 Nov 2019 05:29:04 +0000
Message-ID: <72811.r311507700@nixpkgs.nixlore.dev>
In-Reply-To: <72811@nixpkgs.nixlore.dev>
References: <72811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72811#pullrequestreview-311507700
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
[2 built (1 failed), 27 copied (27.1 MiB), 5.3 MiB DL]
error: build of '/nix/store/s9fw8sp3a3ch9665smyd9vrf9d5pm1ha-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72811
1 package failed to build:
python38Packages.nvchecker

1 package were build:
python37Packages.nvchecker
```
python38 package fails due to pycurl failure

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
