From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Tue, 09 Oct 2018 21:45:36 +0000
Message-ID: <47893.c428363951@nixpkgs.nixlore.dev>
In-Reply-To: <47893@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#issuecomment-428363951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47893&attempt_id=e4ced6f8-f55f-49f6-a037-299cfc6bbc0c)

Attempted: luigi

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/lib  /nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/bin
patching script interpreter paths in /nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9
/nix/store/n698z0pvmzdzxc166ly7sf2afa5piyyy-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9...
wrapping `/nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/bin/luigi'...
wrapping `/nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/bin/luigid'...
wrapping `/nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/bin/luigi-deps-tree'...
wrapping `/nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/bin/luigi-deps'...
wrapping `/nix/store/kb0jjdpvi5qvzvb4l5f9w11ijvhj1ch0-luigi-2.7.9/bin/luigi-grep'...
```
