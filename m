From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: init at 1.7
Date: Fri, 22 Jun 2018 08:09:09 +0000
Message-ID: <42353.c399359551@nixpkgs.nixlore.dev>
In-Reply-To: <42353@nixpkgs.nixlore.dev>
References: <42353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42353#issuecomment-399359551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42353&attempt_id=d47aea5e-22c2-43ca-b1f3-174a7a89718a)

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.python-ptrcl, python3Packages.python-ptrcl

Partial log (click to expand)
```
Cannot nix-instantiate `pythonPackages.python-ptrcl' because:
error: attribute 'python-ptrcl' in selection path 'pythonPackages.python-ptrcl' not found

Cannot nix-instantiate `python3Packages.python-ptrcl' because:
error: attribute 'python-ptrcl' in selection path 'python3Packages.python-ptrcl' not found

```
