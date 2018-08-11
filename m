From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove redundant flootty package and update the correct package
Date: Sat, 11 Aug 2018 22:02:04 +0000
Message-ID: <44889.c412304146@nixpkgs.nixlore.dev>
In-Reply-To: <44889@nixpkgs.nixlore.dev>
References: <44889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44889#issuecomment-412304146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44889&attempt_id=3e95e5fa-d98a-40a5-a54e-6c1447c6e09f)

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.flootty, python3.pkgs.flootty

Partial log (click to expand)
```
Cannot nix-instantiate `python2.pkgs.flootty' because:
error: attribute 'flootty' in selection path 'python2.pkgs.flootty' not found

Cannot nix-instantiate `python3.pkgs.flootty' because:
error: attribute 'flootty' in selection path 'python3.pkgs.flootty' not found

```
