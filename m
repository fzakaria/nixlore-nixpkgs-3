From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.8 -> 6.5.0
Date: Thu, 14 Jun 2018 21:08:58 +0000
Message-ID: <42038.c397439031@nixpkgs.nixlore.dev>
In-Reply-To: <42038@nixpkgs.nixlore.dev>
References: <42038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42038#issuecomment-397439031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42038&attempt_id=cc8bd895-1fca-4310-97bc-583890deb32e)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/bin/ace_gperf
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/lib  /nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/bin
patching script interpreter paths in /nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0
/nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/qrsbpchqw6xkfjk74cvg7p3h0pz3agzy-perl-5.24.3/bin/perl"
/nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/qrsbpchqw6xkfjk74cvg7p3h0pz3agzy-perl-5.24.3/bin/perl"
/nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/qrsbpchqw6xkfjk74cvg7p3h0pz3agzy-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0...
/nix/store/4fh87988qw0bjzks9cy73ly1np8bkkn3-ace-6.5.0
```
