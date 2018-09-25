From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qboot: 20150603 -> 20170330, fix build
Date: Tue, 25 Sep 2018 20:28:03 +0000
Message-ID: <47364.c424489736@nixpkgs.nixlore.dev>
In-Reply-To: <47364@nixpkgs.nixlore.dev>
References: <47364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47364#issuecomment-424489736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47364&attempt_id=0fb20ef2-0f3b-4bed-9364-ac4fed3aa8e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: qboot

Partial log (click to expand)
```
Cannot nix-instantiate `qboot' because:
error: assertion failed at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/stage.nix:150:21

```
