From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: init at 1.7
Date: Tue, 03 Jul 2018 02:46:34 +0000
Message-ID: <42353.c401996526@nixpkgs.nixlore.dev>
In-Reply-To: <42353@nixpkgs.nixlore.dev>
References: <42353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42353#issuecomment-401996526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42353&attempt_id=48370bb9-e8bd-4377-bb1a-641c7d95a11e)

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.python-ptrcl, python3.pkgs.python-ptrcl

Partial log (click to expand)
```
Cannot nix-instantiate `python2.pkgs.python-ptrcl' because:
error: attribute 'python-ptrcl' in selection path 'python2.pkgs.python-ptrcl' not found

Cannot nix-instantiate `python3.pkgs.python-ptrcl' because:
error: attribute 'python-ptrcl' in selection path 'python3.pkgs.python-ptrcl' not found

```
