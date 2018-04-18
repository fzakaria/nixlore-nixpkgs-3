From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Wed, 18 Apr 2018 19:55:16 +0000
Message-ID: <39120.c382509256@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-382509256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39120&attempt_id=75441cde-2979-423a-b1e8-31a45116ce0d)

The following builds were skipped because they don't evaluate on x86_64-darwin: python3.pkgs.uproot

Partial log (click to expand)
```
Cannot nix-instantiate `python3.pkgs.uproot' because:
error: attribute 'uproot' in selection path 'python3.pkgs.uproot' not found

```
