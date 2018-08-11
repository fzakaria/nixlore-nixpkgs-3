From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove redundant flootty package and update the correct package
Date: Sat, 11 Aug 2018 22:02:11 +0000
Message-ID: <44889.c412304157@nixpkgs.nixlore.dev>
In-Reply-To: <44889@nixpkgs.nixlore.dev>
References: <44889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44889#issuecomment-412304157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44889&attempt_id=7b89cb27-f201-44ce-a21a-df706caa0b4f)

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.flootty, python3.pkgs.flootty

Partial log (click to expand)
```
Cannot nix-instantiate `python2.pkgs.flootty' because:
error: attribute 'flootty' in selection path 'python2.pkgs.flootty' not found

Cannot nix-instantiate `python3.pkgs.flootty' because:
error: attribute 'flootty' in selection path 'python3.pkgs.flootty' not found

```
