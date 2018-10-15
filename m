From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BoltzTraP2: init at 18.9.1
Date: Mon, 15 Oct 2018 19:12:56 +0000
Message-ID: <48182.c429978283@nixpkgs.nixlore.dev>
In-Reply-To: <48182@nixpkgs.nixlore.dev>
References: <48182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48182#issuecomment-429978283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48182&attempt_id=b0d51aed-3a57-4c89-b7d7-6fbaa31dcbc3)

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.atomman

Partial log (click to expand)
```
Cannot nix-instantiate `python3Packages.atomman' because:
error: attribute 'atomman' in selection path 'python3Packages.atomman' not found

```
