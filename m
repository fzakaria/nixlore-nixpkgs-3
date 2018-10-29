From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: preload docker images
Date: Mon, 29 Oct 2018 09:48:23 +0000
Message-ID: <49379.c433847995@nixpkgs.nixlore.dev>
In-Reply-To: <49379@nixpkgs.nixlore.dev>
References: <49379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49379#issuecomment-433847995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49379&attempt_id=1467911d-e89a-4f91-a632-f8d3c436eaba)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.docker-preloader

Partial log (click to expand)
```
Cannot nix-instantiate `tests.docker-preloader' because:
error: syntax error, unexpected INT, at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/nixos/release.nix:271:1

```
