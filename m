From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild pollutes current directory with "result" symlink
Date: Mon, 29 Oct 2018 09:13:31 +0000
Message-ID: <12665.c433837627@nixpkgs.nixlore.dev>
In-Reply-To: <12665@nixpkgs.nixlore.dev>
References: <12665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12665#issuecomment-433837627
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goodwillcoding 
There is no such option to `nixos-rebuild` as `--no-out`
```
$ nixos-rebuild --no-out
/run/current-system/sw/bin/nixos-rebuild: unknown option `--no-output'
```
How shall one prevent `nixos-rebuild` to create those symlinks?
