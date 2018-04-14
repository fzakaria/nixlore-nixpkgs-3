From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fpylll: init at 0.3.0dev
Date: Sat, 14 Apr 2018 07:30:49 +0000
Message-ID: <38790.c381310406@nixpkgs.nixlore.dev>
In-Reply-To: <38790@nixpkgs.nixlore.dev>
References: <38790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38790#issuecomment-381310406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38790&attempt_id=d48c9a22-2ba0-4156-9a71-3a08a577a663)

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.fpyll, python3.pkgs.fpyll

Partial log (click to expand)
```
Cannot nix-instantiate `python2.pkgs.fpyll' because:
[31;1merror:[0m attribute 'fpyll' in selection path 'python2.pkgs.fpyll' not found

Cannot nix-instantiate `python3.pkgs.fpyll' because:
[31;1merror:[0m attribute 'fpyll' in selection path 'python3.pkgs.fpyll' not found

```
