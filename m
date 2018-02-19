From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [CI-test] jekyll: Update the dependencies
Date: Mon, 19 Feb 2018 20:58:38 +0000
Message-ID: <35199.c366801233@nixpkgs.nixlore.dev>
In-Reply-To: <35199@nixpkgs.nixlore.dev>
References: <35199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35199#issuecomment-366801233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35199&attempt_id=79aad121-6057-4820-ab23-91dc0efd870e)

Partial log (click to expand)
```
/nix/store/wa5rsziivalch5qcgyxd2rybxfcix4gz-ruby2.4.3-jekyll-sitemap-1.2.0/lib/ruby/gems/2.4.0/gems/jekyll-sitemap-1.2.0/script/cibuild: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4xa27c047dmgzzpabb7ndf4cagz57wwm-ruby2.4.3-jemoji-0.9.0
patching script interpreter paths in /nix/store/4xa27c047dmgzzpabb7ndf4cagz57wwm-ruby2.4.3-jemoji-0.9.0
/nix/store/wa5rsziivalch5qcgyxd2rybxfcix4gz-ruby2.4.3-jekyll-sitemap-1.2.0/lib/ruby/gems/2.4.0/gems/jekyll-sitemap-1.2.0/script/bootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4xa27c047dmgzzpabb7ndf4cagz57wwm-ruby2.4.3-jemoji-0.9.0...
checking for references to /build in /nix/store/wa5rsziivalch5qcgyxd2rybxfcix4gz-ruby2.4.3-jekyll-sitemap-1.2.0...
building '/nix/store/ql352h48y21wcirhha35hx1b05gjmm6p-jekyll-3.7.2.drv'...
created 134 symlinks in user environment
/nix/store/84p6mnccvlz8x6a72f3dvkypffhhl9a6-jekyll-3.7.2
```
