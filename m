From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] gollum, jekyll (security backports)
Date: Thu, 04 Oct 2018 19:39:21 +0000
Message-ID: <47884.c427144097@nixpkgs.nixlore.dev>
In-Reply-To: <47884@nixpkgs.nixlore.dev>
References: <47884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47884#issuecomment-427144097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47884&attempt_id=ea7bb1b4-6ec9-4bc2-b436-95a3698dea21)

Attempted: gollum, jekyll

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/fq26vj02g60c0wjyy7fp6dr1jz6lfblk-ruby2.5.1-gollum-4.1.4
/nix/store/fq26vj02g60c0wjyy7fp6dr1jz6lfblk-ruby2.5.1-gollum-4.1.4/lib/ruby/gems/2.5.0/gems/gollum-4.1.4/bin/gollum: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/fq26vj02g60c0wjyy7fp6dr1jz6lfblk-ruby2.5.1-gollum-4.1.4/lib/ruby/gems/2.5.0/gems/gollum-4.1.4/contrib/sysv-debian/init.d/gollum: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fq26vj02g60c0wjyy7fp6dr1jz6lfblk-ruby2.5.1-gollum-4.1.4...
building '/nix/store/limdqfc18igmp4ydidwsxrh7429mcj6l-gollum-4.1.4-gems.drv'...
created 103 symlinks in user environment
building '/nix/store/b66rhfgi5gd623frz1nxra779ihpn891-gollum-4.1.4.drv'...
installing
error: build of '/nix/store/4lqm09g0a6yvhpx5d8d9hgl4k1fcjj2i-jekyll-3.8.4.drv' failed
```
