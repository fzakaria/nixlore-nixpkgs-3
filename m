From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scss_lint: init at 0.57.1
Date: Tue, 27 Nov 2018 09:01:16 +0000
Message-ID: <51103.c441979434@nixpkgs.nixlore.dev>
In-Reply-To: <51103@nixpkgs.nixlore.dev>
References: <51103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51103#issuecomment-441979434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51103&attempt_id=63943a3f-8334-4d6e-9c00-4fe3f8ff87c8)

Attempted: scss_lint

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r3rmw2dlcrhd5ifxj93g87sq5jiiprah-ruby2.5.3-scss_lint-0.57.1
patching script interpreter paths in /nix/store/r3rmw2dlcrhd5ifxj93g87sq5jiiprah-ruby2.5.3-scss_lint-0.57.1
/nix/store/r3rmw2dlcrhd5ifxj93g87sq5jiiprah-ruby2.5.3-scss_lint-0.57.1/lib/ruby/gems/2.5.0/gems/scss_lint-0.57.1/bin/scss-lint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ika1q830fhx778vdrnpbpsz2a4386yl6-ruby-2.5.3/bin/ruby"
checking for references to /build in /nix/store/r3rmw2dlcrhd5ifxj93g87sq5jiiprah-ruby2.5.3-scss_lint-0.57.1...
building '/nix/store/2cmcs4fyw0kcrk0w109gl880f95a48b5-scss_lint-0.57.1.drv'...
created 32 symlinks in user environment
cannot link '/nix/store/.links/19pbqznsnf4lw01m6xdp8pwdrkn38f9fc26n9g7bbaxqa270qslc' to '/nix/store/8vgnq8rjbm7syl5rsz6asryb5aiikqvc-scss_lint-0.57.1/lib/ruby/gems/2.5.0/gems/rb-inotify-0.9.10': No space left on device
building '/nix/store/qbn8snzj9pv6vy0576fwzr9v60gv9dhr-scss_lint-0.57.1.drv'...
/nix/store/z7czcphb1a680iila3rwcp8n2hr0c9bq-scss_lint-0.57.1
```
