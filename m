From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 10.1.2 -> 11.9.0
Date: Sat, 31 Mar 2018 04:03:37 +0000
Message-ID: <38166.c377663975@nixpkgs.nixlore.dev>
In-Reply-To: <38166@nixpkgs.nixlore.dev>
References: <38166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38166#issuecomment-377663975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38166&attempt_id=2a18e4ec-7df4-467d-82f6-e1c8c3cf111b)

Attempted: pipenv

Partial log (click to expand)
```
Successfully installed pipenv-11.9.0
/private/tmp/nix-build-pipenv-11.9.0.drv-0/pipenv-11.9.0
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0/lib  /nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0/bin
patching script interpreter paths in /nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0
wrapping `/nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0/bin/pewtwo'...
wrapping `/nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0/bin/pipenv'...
wrapping `/nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0/bin/pipenv-resolver'...
/nix/store/a52l8r9nf8f9gpyxixzg3iabsn6819kf-pipenv-11.9.0
```
