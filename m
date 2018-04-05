From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update my packages
Date: Thu, 05 Apr 2018 10:26:31 +0000
Message-ID: <38456.c378890461@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456#issuecomment-378890461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38456&attempt_id=bc48f9fb-0fdd-4781-9aff-dd68a350cc90)

Attempted: fava

Partial log (click to expand)
```
Requirement already satisfied: rsa>=3.1.4 in /nix/store/5ab8bfhc0ydylqn2cpb0016yqkz46jz2-python3.6-rsa-3.4.2/lib/python3.6/site-packages (from oauth2client->google-api-python-client->beancount>=2.0b15->fava==1.7)
Installing collected packages: fava
Successfully installed fava-1.7
/private/tmp/nix-build-fava-1.7.drv-0/fava-1.7
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxfwq68l6by4yj7zp9jkb10plzq1dpck-fava-1.7/lib  /nix/store/nxfwq68l6by4yj7zp9jkb10plzq1dpck-fava-1.7/bin
patching script interpreter paths in /nix/store/nxfwq68l6by4yj7zp9jkb10plzq1dpck-fava-1.7
wrapping `/nix/store/nxfwq68l6by4yj7zp9jkb10plzq1dpck-fava-1.7/bin/fava'...
/nix/store/nxfwq68l6by4yj7zp9jkb10plzq1dpck-fava-1.7
```
