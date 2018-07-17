From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 16:26:06 +0000
Message-ID: <43646.c405643622@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405643622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=55542de3-511d-4ff3-8ce7-e4af56290cf8)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.utillinuxMinimal

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.utillinuxMinimal' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
