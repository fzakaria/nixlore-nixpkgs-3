From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.2.1.0 -> 9.2.4.0
Date: Mon, 19 Nov 2018 13:03:37 +0000
Message-ID: <50716.c439885671@nixpkgs.nixlore.dev>
In-Reply-To: <50716@nixpkgs.nixlore.dev>
References: <50716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50716#issuecomment-439885671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50716&attempt_id=e6e170fc-a6f6-4074-b3ff-50acc0d9d4f6)

Attempted: jruby

Partial log (click to expand)
```
mkdir: created directory '/nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/lib/jruby/gems'
mkdir: created directory '/nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/lib/jruby/gems/2.3.0'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/lib  /nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/bin
patching script interpreter paths in /nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0
/nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/alhgv15n7iz142hc6yhnsz3vk61vywf7-jruby-9.2.4.0
```
