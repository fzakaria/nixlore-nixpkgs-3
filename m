From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.svgwrite: refactor fix broken build
Date: Fri, 03 Jan 2020 10:17:44 +0000
Message-ID: <76790.r338017906@nixpkgs.nixlore.dev>
In-Reply-To: <76790@nixpkgs.nixlore.dev>
References: <76790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76790#pullrequestreview-338017906
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failure is from upstream python3.8 issue
```
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/cz0m79jvblz8lbjkn99k0wnw9xzlkn4l-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/76790
2 package marked as broken and skipped:
python37Packages.qasm2image python38Packages.qasm2image

1 package failed to build:
python38Packages.svgwrite

2 package built:
python27Packages.svgwrite python37Packages.svgwrite
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
