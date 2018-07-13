From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cypari2: 1.1.4 -> 1.2.1
Date: Fri, 13 Jul 2018 20:51:22 +0000
Message-ID: <43496.c404950763@nixpkgs.nixlore.dev>
In-Reply-To: <43496@nixpkgs.nixlore.dev>
References: <43496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43496#issuecomment-404950763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43496&attempt_id=11be03bf-78c5-4b8d-9a3c-746e85facd38)

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.cypari, python3Packages.cypari

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.cypari' because:
error: attribute 'cypari' in selection path 'python2Packages.cypari' not found

Cannot nix-instantiate `python3Packages.cypari' because:
error: attribute 'cypari' in selection path 'python3Packages.cypari' not found

```
