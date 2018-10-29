From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: preload docker images
Date: Mon, 29 Oct 2018 09:42:09 +0000
Message-ID: <49379.c433846171@nixpkgs.nixlore.dev>
In-Reply-To: <49379@nixpkgs.nixlore.dev>
References: <49379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49379#issuecomment-433846171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49379&attempt_id=25322379-0f19-4314-bcdf-e3b07b56e33f)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.docker-preloader

Partial log (click to expand)
```
Cannot nix-instantiate `tests.docker-preloader' because:
error: syntax error, unexpected INT, at /var/lib/gc-of-borg/nix-test-rs-24/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-24/nixos/release.nix:271:1

```
