From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: init at 9.5.0, libunarr: init at 1.0.1
Date: Fri, 09 Nov 2018 17:04:09 +0000
Message-ID: <49737.c437425622@nixpkgs.nixlore.dev>
In-Reply-To: <49737@nixpkgs.nixlore.dev>
References: <49737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49737#issuecomment-437425622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49737&attempt_id=e68ce452-9835-49b2-bd54-8588cbd2f967)

Attempted: libunarr, yacreader

Partial log (click to expand)
```
shrinking /nix/store/b60crl0qm5c16mwhvbrws66mn75lrj3h-yacreader-9.5.0/bin/YACReader
gzipping man pages under /nix/store/b60crl0qm5c16mwhvbrws66mn75lrj3h-yacreader-9.5.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b60crl0qm5c16mwhvbrws66mn75lrj3h-yacreader-9.5.0/bin
patching script interpreter paths in /nix/store/b60crl0qm5c16mwhvbrws66mn75lrj3h-yacreader-9.5.0
checking for references to /build in /nix/store/b60crl0qm5c16mwhvbrws66mn75lrj3h-yacreader-9.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/xm8y77js158341c7gp28xrvjaj4m2gfh-libunarr-1.0.1
/nix/store/b60crl0qm5c16mwhvbrws66mn75lrj3h-yacreader-9.5.0
```
