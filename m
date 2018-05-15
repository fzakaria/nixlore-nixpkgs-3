From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docker-pycreds: 0.2.2 -> 0.2.3
Date: Tue, 15 May 2018 14:19:54 +0000
Message-ID: <40498.c389184255@nixpkgs.nixlore.dev>
In-Reply-To: <40498@nixpkgs.nixlore.dev>
References: <40498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40498#issuecomment-389184255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40498&attempt_id=20da6e6f-3bd2-4c87-a6c9-1468e60eeb34)

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.docker-pycreds, python3Packages.docker-pycreds

Partial log (click to expand)
```
Cannot nix-instantiate `pythonPackages.docker-pycreds' because:
[31;1merror:[0m attribute 'docker-pycreds' in selection path 'pythonPackages.docker-pycreds' not found

Cannot nix-instantiate `python3Packages.docker-pycreds' because:
[31;1merror:[0m attribute 'docker-pycreds' in selection path 'python3Packages.docker-pycreds' not found

```
