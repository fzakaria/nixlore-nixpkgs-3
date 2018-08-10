From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinotify-kqueue: init at 20180201
Date: Fri, 10 Aug 2018 00:23:36 +0000
Message-ID: <44852.c411938265@nixpkgs.nixlore.dev>
In-Reply-To: <44852@nixpkgs.nixlore.dev>
References: <44852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44852#issuecomment-411938265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44852&attempt_id=b368c9e9-0dc7-47f4-8913-6ae565a1a12d)

Attempted: libinotify-kqueue

Partial log (click to expand)
```
(cd /nix/store/gbvy2qw9vs2zxhcgspfxfjzgy56a9cgf-libinotify-kqueue-20180201/share/man/man3 && rm -f inotify_set_param.3 && ln -s libinotify.3 inotify_set_param.3)
(cd /nix/store/gbvy2qw9vs2zxhcgspfxfjzgy56a9cgf-libinotify-kqueue-20180201/share/man/man3 && rm -f inotify_event.3 && ln -s libinotify.3 inotify_event.3)
make[2]: Leaving directory '/private/tmp/nix-build-libinotify-kqueue-20180201.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libinotify-kqueue-20180201.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/gbvy2qw9vs2zxhcgspfxfjzgy56a9cgf-libinotify-kqueue-20180201/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbvy2qw9vs2zxhcgspfxfjzgy56a9cgf-libinotify-kqueue-20180201/lib
patching script interpreter paths in /nix/store/gbvy2qw9vs2zxhcgspfxfjzgy56a9cgf-libinotify-kqueue-20180201
/nix/store/gbvy2qw9vs2zxhcgspfxfjzgy56a9cgf-libinotify-kqueue-20180201
```
