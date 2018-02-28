From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkvtoolnix: 20.0.0. -> 21.0.0
Date: Wed, 28 Feb 2018 23:32:26 +0000
Message-ID: <36145.c369420906@nixpkgs.nixlore.dev>
In-Reply-To: <36145@nixpkgs.nixlore.dev>
References: <36145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36145#issuecomment-369420906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36145&attempt_id=7ee9475e-09ca-4547-a383-caabb0728ef3)

Partial log (click to expand)
```
shrinking /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0/bin/mkvinfo
shrinking /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0/bin/mkvmerge
shrinking /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0/bin/mkvtoolnix-gui
gzipping man pages under /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0/bin 
patching script interpreter paths in /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0
checking for references to /tmp/nix-build-mkvtoolnix-21.0.0.drv-0 in /nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0...
postPatchMkspecs
/nix/store/2b4d721nw7w3r9ah9b059c9l9wcsn8ni-mkvtoolnix-21.0.0
```
