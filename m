From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: "backport" another patch, fix crash w/Go and Octave
Date: Thu, 12 Jul 2018 17:06:41 +0000
Message-ID: <43423.c404582440@nixpkgs.nixlore.dev>
In-Reply-To: <43423@nixpkgs.nixlore.dev>
References: <43423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43423#issuecomment-404582440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43423&attempt_id=8a92bfc4-90cb-4d37-8ca5-12cf8caf2a15)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.pythonPackages.numpy

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.pythonPackages.numpy' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
