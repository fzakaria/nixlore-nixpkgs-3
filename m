From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail: 5.4 -> 5.5
Date: Tue, 27 Feb 2018 02:51:16 +0000
Message-ID: <35707.c368729092@nixpkgs.nixlore.dev>
In-Reply-To: <35707@nixpkgs.nixlore.dev>
References: <35707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35707#issuecomment-368729092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35707&attempt_id=6c730fa5-077c-492a-bb3c-63fdc56f4eb1)

Partial log (click to expand)
```
gzipping man pages under /nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/lib  /nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/bin 
patching script interpreter paths in /nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5
checking for references to /tmp/nix-build-getmail-5.5.drv-0 in /nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5...
wrapping `/nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/bin/getmail_mbox'...
wrapping `/nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/bin/getmail'...
wrapping `/nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/bin/getmail_maildir'...
wrapping `/nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5/bin/getmail_fetch'...
/nix/store/79s8fwglc4hz2di2kzc0nk9s77b9f7h2-getmail-5.5
```
