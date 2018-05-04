From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 14:00:14 +0000
Message-ID: <39968.c386610366@nixpkgs.nixlore.dev>
In-Reply-To: <39968@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#issuecomment-386610366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39968&attempt_id=6e8a2071-3e02-43e8-9104-76f0e7ca3b51)

Attempted: xidlehook

Partial log (click to expand)
```
    = note: expected type `*const u8`
               found type `*mut i8`

error: aborting due to 2 previous errors

error: Could not compile `xidlehook`.

To learn more, run the command again with --verbose.
builder for '/nix/store/dmcbnd409y0j0i4c9dh1dgl5qdr95ljd-xidlehook-0.4.5.drv' failed with exit code 101
[31;1merror:[0m build of '/nix/store/dmcbnd409y0j0i4c9dh1dgl5qdr95ljd-xidlehook-0.4.5.drv' failed
```
