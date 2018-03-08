From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: propagate X11 libs even when building statically against them on Darwin
Date: Thu, 08 Mar 2018 15:07:52 +0000
Message-ID: <36514.c371514736@nixpkgs.nixlore.dev>
In-Reply-To: <36514@nixpkgs.nixlore.dev>
References: <36514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36514#issuecomment-371514736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36514&attempt_id=7a987c55-662a-4d4a-8fa1-3934e257e473)

Partial log (click to expand)
```
these paths will be fetched (0.13 MiB download, 0.43 MiB unpacked):
  /nix/store/daijpnf7hpc6309lghxj3926vq4a08vm-SDL-1.2.15
copying path '/nix/store/daijpnf7hpc6309lghxj3926vq4a08vm-SDL-1.2.15' from 'https://cache.nixos.org'...
/nix/store/daijpnf7hpc6309lghxj3926vq4a08vm-SDL-1.2.15
```
