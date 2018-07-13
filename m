From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cypari2: 1.1.4 -> 1.2.1
Date: Fri, 13 Jul 2018 20:51:11 +0000
Message-ID: <43496.c404950724@nixpkgs.nixlore.dev>
In-Reply-To: <43496@nixpkgs.nixlore.dev>
References: <43496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43496#issuecomment-404950724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43496&attempt_id=32577c29-22b5-4933-9508-f0f52bdc67c9)

The following builds were skipped because they don't evaluate on x86_64-darwin: python2Packages.cypari, python3Packages.cypari

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.cypari' because:
[31;1merror:[0m attribute 'cypari' in selection path 'python2Packages.cypari' not found

Cannot nix-instantiate `python3Packages.cypari' because:
[31;1merror:[0m attribute 'cypari' in selection path 'python3Packages.cypari' not found

```
