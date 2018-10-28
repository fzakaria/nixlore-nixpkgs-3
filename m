From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.47.1 -> 0.49.2
Date: Sun, 28 Oct 2018 19:21:06 +0000
Message-ID: <49178.c433733604@nixpkgs.nixlore.dev>
In-Reply-To: <49178@nixpkgs.nixlore.dev>
References: <49178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49178#issuecomment-433733604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49178&attempt_id=a783c378-3082-4f69-9c82-15a1ad3be5f7)

Attempted: hugo

Partial log (click to expand)
```
remote: Counting objects: 100% (25/25), done.
remote: Compressing objects: 100% (25/25), done.
remote: Total 25 (delta 0), reused 8 (delta 0), pack-reused 0
From https://gopkg.in/yaml.v2
 * tag               v2.2.1     -> FETCH_HEAD
removing `.git'...
Switched to a new branch 'fetchgit'
removing `.git'...
cannot build derivation '/nix/store/64rs8f8b6ahd5z0dilf9ljvqr73zknbf-hugo-0.49.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/64rs8f8b6ahd5z0dilf9ljvqr73zknbf-hugo-0.49.2.drv' failed
```
