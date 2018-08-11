From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove redundant flootty package and update the correct package
Date: Sat, 11 Aug 2018 22:02:29 +0000
Message-ID: <44889.c412304173@nixpkgs.nixlore.dev>
In-Reply-To: <44889@nixpkgs.nixlore.dev>
References: <44889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44889#issuecomment-412304173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44889&attempt_id=e1f0c506-411a-4e10-b246-2e1effb94b0b)

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.flootty, python3.pkgs.flootty

Partial log (click to expand)
```
Cannot nix-instantiate `python2.pkgs.flootty' because:
error: attribute 'flootty' in selection path 'python2.pkgs.flootty' not found

Cannot nix-instantiate `python3.pkgs.flootty' because:
error: attribute 'flootty' in selection path 'python3.pkgs.flootty' not found

```
