From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Mon, 26 Nov 2018 08:54:51 +0000
Message-ID: <50927.c441562822@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-441562822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50927&attempt_id=537387d1-957f-4df5-80d7-bc0a8e7ee816)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1/bin/pgpewrap
gzipping man pages under /nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1
/nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1
/nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0/bin/perl -w"
/nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hawpc70ky7cm0q0d6iqny05wnpx6lyr8-mutt-1.10.1...
```
