From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Wed, 18 Jul 2018 12:55:22 +0000
Message-ID: <43530.c405920383@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-405920383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=c27d84da-ba85-4fcf-a7fc-2c0747704caf)

The following builds were skipped because they don't evaluate on x86_64-linux: bazel

Partial log (click to expand)
```
Cannot nix-instantiate `bazel' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
