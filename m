From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.05.18 -> 2018.07.10
Date: Sun, 15 Jul 2018 07:57:02 +0000
Message-ID: <43548.c405074351@nixpkgs.nixlore.dev>
In-Reply-To: <43548@nixpkgs.nixlore.dev>
References: <43548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43548#issuecomment-405074351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43548&attempt_id=59afec1c-3bb6-4641-85ed-8d67e51a446c)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/227k0zrk5x09csym63l4xk7lfrpwvwbc-python2.7-youtube-dl-2018.07.10/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.7.10
/private/tmp/nix-build-python2.7-youtube-dl-2018.07.10.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/227k0zrk5x09csym63l4xk7lfrpwvwbc-python2.7-youtube-dl-2018.07.10/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/227k0zrk5x09csym63l4xk7lfrpwvwbc-python2.7-youtube-dl-2018.07.10/lib  /nix/store/227k0zrk5x09csym63l4xk7lfrpwvwbc-python2.7-youtube-dl-2018.07.10/bin
patching script interpreter paths in /nix/store/227k0zrk5x09csym63l4xk7lfrpwvwbc-python2.7-youtube-dl-2018.07.10
wrapping `/nix/store/227k0zrk5x09csym63l4xk7lfrpwvwbc-python2.7-youtube-dl-2018.07.10/bin/youtube-dl'...
```
