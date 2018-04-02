From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Mon, 02 Apr 2018 11:12:38 +0000
Message-ID: <38147.c377908961@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-377908961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38147&attempt_id=974052fc-f86d-4d7f-9aa8-6a84bf448aaf)

Attempted: kmsxx, python27Packages.kmsxx, python36Packages.kmsxx

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1afk5xr2mph7rfvnramr8k4a5hl2klw-kmsxx-2017-10-10/lib  /nix/store/k1afk5xr2mph7rfvnramr8k4a5hl2klw-kmsxx-2017-10-10/bin
stripping (with command strip and flags -S) in /nix/store/jzi8hmcl9hrr9hzg3mqf2n3m59ffx86n-kmsxx-2017-10-10/lib  /nix/store/jzi8hmcl9hrr9hzg3mqf2n3m59ffx86n-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/k1afk5xr2mph7rfvnramr8k4a5hl2klw-kmsxx-2017-10-10
patching script interpreter paths in /nix/store/jzi8hmcl9hrr9hzg3mqf2n3m59ffx86n-kmsxx-2017-10-10
checking for references to /build in /nix/store/jzi8hmcl9hrr9hzg3mqf2n3m59ffx86n-kmsxx-2017-10-10...
checking for references to /build in /nix/store/k1afk5xr2mph7rfvnramr8k4a5hl2klw-kmsxx-2017-10-10...
/nix/store/pbsb5p7qixycv6v5ddi9faxsr4ikb4lj-kmsxx-2017-10-10
/nix/store/jzi8hmcl9hrr9hzg3mqf2n3m59ffx86n-kmsxx-2017-10-10
/nix/store/k1afk5xr2mph7rfvnramr8k4a5hl2klw-kmsxx-2017-10-10
```
