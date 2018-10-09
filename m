From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Tue, 09 Oct 2018 21:42:37 +0000
Message-ID: <47893.c428363170@nixpkgs.nixlore.dev>
In-Reply-To: <47893@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#issuecomment-428363170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47893&attempt_id=b2639e7c-8318-4314-bb44-599d8bd6886b)

Attempted: luigi

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/lib  /nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/bin
patching script interpreter paths in /nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9
/nix/store/n698z0pvmzdzxc166ly7sf2afa5piyyy-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9...
wrapping `/nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/bin/luigid'...
wrapping `/nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/bin/luigi-grep'...
wrapping `/nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/bin/luigi-deps-tree'...
wrapping `/nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/bin/luigi-deps'...
wrapping `/nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9/bin/luigi'...
/nix/store/zgqz4alhs309b2m2ngl0nhdibyrx397k-luigi-2.7.9
```
