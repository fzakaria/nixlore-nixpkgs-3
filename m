From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 23.2.1 -> 24.0.1
Date: Tue, 01 Oct 2019 01:01:07 +0000
Message-ID: <69701.r295324715@nixpkgs.nixlore.dev>
In-Reply-To: <69701@nixpkgs.nixlore.dev>
References: <69701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69701#pullrequestreview-295324715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (obs-linuxbrowser is broken on master due to cef-binary)
executable seems to work

```
[2 built (1 failed), 22 copied (171.0 MiB), 32.4 MiB DL]
error: build of '/nix/store/kr4jrjbhc03lc2v0akgn60wzj09msn7n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69701
1 package failed to build:
obs-linuxbrowser

1 package were build:
obs-studio
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
