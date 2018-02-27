From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.13.0 -> 9.1.16.0
Date: Tue, 27 Feb 2018 03:47:02 +0000
Message-ID: <35736.c368738128@nixpkgs.nixlore.dev>
In-Reply-To: <35736@nixpkgs.nixlore.dev>
References: <35736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35736#issuecomment-368738128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35736&attempt_id=363f6e16-57e8-4598-8690-02e1eb313ed4)

Partial log (click to expand)
```
mkdir: created directory '/nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/lib/jruby/gems'
mkdir: created directory '/nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/lib/jruby/gems/2.3.0'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/lib  /nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/bin
patching script interpreter paths in /nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0
/nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/06wn7cgqp4jk3kbjqdryy956n2qjnn2b-jruby-9.1.16.0
```
