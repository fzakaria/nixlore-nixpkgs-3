From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: fix smime_keys openssl path, closes #35654
Date: Mon, 26 Feb 2018 22:41:57 +0000
Message-ID: <35656.c368677279@nixpkgs.nixlore.dev>
In-Reply-To: <35656@nixpkgs.nixlore.dev>
References: <35656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35656#issuecomment-368677279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35656&attempt_id=faf35526-b6df-4016-8e18-795a7fb4ed4b)

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/libexec  /nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/bin
patching script interpreter paths in /nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/1avwzh7lwf5pf4bhlysx8pkb8ycvkgfa-neomutt-20180223
```
