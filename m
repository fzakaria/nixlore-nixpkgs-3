From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Tue, 25 Sep 2018 01:36:03 +0000
Message-ID: <45574.c424178454@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-424178454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=c2c6f169-35c1-444d-b8e5-7fcbb88d6459)

Attempted: gitaly

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab,, gitlab-workhorse,, gitlab-shell,

Partial log (click to expand)
```
Successfully installed github-linguist-6.2.0
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/a3wvlyhpyqp0602r6bnx9r9dasnkcmwg-ruby2.5.1-github-linguist-6.2.0
/nix/store/a3wvlyhpyqp0602r6bnx9r9dasnkcmwg-ruby2.5.1-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s5p6cwgz63pp1wgln9f7bg7sgy5jyrm-ruby-2.5.1/bin/ruby"
/nix/store/a3wvlyhpyqp0602r6bnx9r9dasnkcmwg-ruby2.5.1-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/git-linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s5p6cwgz63pp1wgln9f7bg7sgy5jyrm-ruby-2.5.1/bin/ruby"
cannot build derivation '/nix/store/7zcgfzw5w42p2qcg07jfym2crnc6s51a-gitaly-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k4cgxb1niwqrmc5921i5swrjydv4jvkz-wrapped-ruby-gitaly-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v414x45zkxag8z77s8zgv2519iaaas6q-gitaly-0.120.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v414x45zkxag8z77s8zgv2519iaaas6q-gitaly-0.120.0.drv' failed
```
