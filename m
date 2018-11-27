From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scss_lint: init at 0.57.1
Date: Tue, 27 Nov 2018 22:10:21 +0000
Message-ID: <51103.c442236808@nixpkgs.nixlore.dev>
In-Reply-To: <51103@nixpkgs.nixlore.dev>
References: <51103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51103#issuecomment-442236808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51103&attempt_id=e4cba0de-96ab-4a96-9245-55f918a0c3d5)

Attempted: scss-lint

Partial log (click to expand)
```
  Gem home: /nix/store/ijfynaxxq8l7ga72lfyb71rrkxkdx6db-ruby2.5.3-scss_lint-0.57.1/lib/ruby/gems/2.5.0
Successfully installed scss_lint-0.57.1
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/ijfynaxxq8l7ga72lfyb71rrkxkdx6db-ruby2.5.3-scss_lint-0.57.1
/nix/store/ijfynaxxq8l7ga72lfyb71rrkxkdx6db-ruby2.5.3-scss_lint-0.57.1/lib/ruby/gems/2.5.0/gems/scss_lint-0.57.1/bin/scss-lint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/l977nffsm9vikszj4znjlnhgg57gzdc1-ruby-2.5.3/bin/ruby"
building '/nix/store/6r3kalmsdvfa50qr3hg2rb9qb7r752fj-scss_lint-0.57.1.drv'...
created 32 symlinks in user environment
building '/nix/store/spwi1sry2hl2ai6vfa50vpmqi5p98qx3-scss_lint-0.57.1.drv'...
/nix/store/2mrj0qfbpipv0f4s2cs34qc7i5q5dis1-scss_lint-0.57.1
```
