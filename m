From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Wed, 18 Apr 2018 19:55:26 +0000
Message-ID: <39120.c382509309@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-382509309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39120&attempt_id=e98c578c-b807-464e-ba06-3bcd2d4ff0d5)

The following builds were skipped because they don't evaluate on aarch64-linux: python3.pkgs.uproot

Partial log (click to expand)
```
Cannot nix-instantiate `python3.pkgs.uproot' because:
[31;1merror:[0m attribute 'uproot' in selection path 'python3.pkgs.uproot' not found

```
