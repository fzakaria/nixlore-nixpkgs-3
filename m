From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.11 -> 2.1.12
Date: Fri, 30 Mar 2018 18:15:27 +0000
Message-ID: <38141.c377587355@nixpkgs.nixlore.dev>
In-Reply-To: <38141@nixpkgs.nixlore.dev>
References: <38141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38141#issuecomment-377587355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38141&attempt_id=d152a778-18ef-4b96-912a-c1e3ec0723fd)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12/lib/python2.7/site-packages/talloc.so
shrinking /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12/lib/libtalloc-compat1-2.1.12.so
shrinking /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12/lib/libpytalloc-util.so.2.1.12
shrinking /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12/lib/libtalloc.so.2.1.12
gzipping man pages under /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12/lib
patching script interpreter paths in /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12
checking for references to /build in /nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12...
/nix/store/9yy48ck3ahhkisjaj5w2w3wsmqg2bgxw-talloc-2.1.12
```
