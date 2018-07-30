From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq fix darwin build
Date: Mon, 30 Jul 2018 12:26:07 +0000
Message-ID: <44228.c408845834@nixpkgs.nixlore.dev>
In-Reply-To: <44228@nixpkgs.nixlore.dev>
References: <44228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44228#issuecomment-408845834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44228&attempt_id=2d7f021d-daca-472a-927f-29eb39d2b7e3)

Attempted: jq

Partial log (click to expand)
```
these paths will be fetched (0.29 MiB download, 1.19 MiB unpacked):
  /nix/store/5s8xhklzb3nhq66c5d6r7ijvvw0z6zr6-jq-1.5-lib
  /nix/store/dwzp32mn41wq14m96rm7gvmp39jvg5wi-jq-1.5-bin
  /nix/store/j6p8bihnnx88xx4xi79l7fy0k259wfxr-onig-6.8.2
copying path '/nix/store/j6p8bihnnx88xx4xi79l7fy0k259wfxr-onig-6.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5s8xhklzb3nhq66c5d6r7ijvvw0z6zr6-jq-1.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dwzp32mn41wq14m96rm7gvmp39jvg5wi-jq-1.5-bin' from 'https://cache.nixos.org'...
/nix/store/dwzp32mn41wq14m96rm7gvmp39jvg5wi-jq-1.5-bin
```
