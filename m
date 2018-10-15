From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BoltzTraP2: init at 18.9.1
Date: Mon, 15 Oct 2018 19:13:31 +0000
Message-ID: <48182.c429978482@nixpkgs.nixlore.dev>
In-Reply-To: <48182@nixpkgs.nixlore.dev>
References: <48182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48182#issuecomment-429978482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48182&attempt_id=2c315bca-cfb8-47f0-86c7-a951fe04e310)

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.atomman

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.atomman' because:
error: attribute 'atomman' in selection path 'python2Packages.atomman' not found

```
