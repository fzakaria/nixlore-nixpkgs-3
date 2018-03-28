From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Wed, 28 Mar 2018 10:12:29 +0000
Message-ID: <37952.c376834577@nixpkgs.nixlore.dev>
In-Reply-To: <37952@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#issuecomment-376834577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37952&attempt_id=cd51fc9e-7d5e-45f1-a060-dea91bfbef00)

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackage.nipype

Partial log (click to expand)
```
Cannot nix-instantiate `pythonPackage.nipype' because:
[31;1merror:[0m attribute 'pythonPackage' in selection path 'pythonPackage.nipype' not found

```
