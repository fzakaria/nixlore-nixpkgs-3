From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshon: 20140712 -> 20160111.2
Date: Fri, 09 Mar 2018 04:46:24 +0000
Message-ID: <36602.c371712266@nixpkgs.nixlore.dev>
In-Reply-To: <36602@nixpkgs.nixlore.dev>
References: <36602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36602#issuecomment-371712266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36602&attempt_id=1751c86c-c859-4b95-a21f-6164f6aa7e24)

Partial log (click to expand)
```
installing
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
install -D jshon /nix/store/96z9pqzjifbx5ljyxn0g8cyq9zhfnwbn-jshon-20160111.2/bin/jshon
install -D jshon.1 /nix/store/96z9pqzjifbx5ljyxn0g8cyq9zhfnwbn-jshon-20160111.2/share/man/man1//jshon.1
post-installation fixup
gzipping man pages under /nix/store/96z9pqzjifbx5ljyxn0g8cyq9zhfnwbn-jshon-20160111.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/96z9pqzjifbx5ljyxn0g8cyq9zhfnwbn-jshon-20160111.2/bin
patching script interpreter paths in /nix/store/96z9pqzjifbx5ljyxn0g8cyq9zhfnwbn-jshon-20160111.2
/nix/store/96z9pqzjifbx5ljyxn0g8cyq9zhfnwbn-jshon-20160111.2
```
