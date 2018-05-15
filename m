From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docker-pycreds: 0.2.2 -> 0.2.3
Date: Tue, 15 May 2018 14:19:59 +0000
Message-ID: <40498.c389184295@nixpkgs.nixlore.dev>
In-Reply-To: <40498@nixpkgs.nixlore.dev>
References: <40498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40498#issuecomment-389184295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40498&attempt_id=2205dc7f-a52d-4eba-be03-05c6b50df1ff)

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.docker-pycreds, python3Packages.docker-pycreds

Partial log (click to expand)
```
Cannot nix-instantiate `pythonPackages.docker-pycreds' because:
[31;1merror:[0m attribute 'docker-pycreds' in selection path 'pythonPackages.docker-pycreds' not found

Cannot nix-instantiate `python3Packages.docker-pycreds' because:
[31;1merror:[0m attribute 'docker-pycreds' in selection path 'python3Packages.docker-pycreds' not found

```
