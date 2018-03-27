From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-terminal: fixes "Using the 'memory' GSettings backend" issue
Date: Tue, 27 Mar 2018 22:50:35 +0000
Message-ID: <37896.c376701237@nixpkgs.nixlore.dev>
In-Reply-To: <37896@nixpkgs.nixlore.dev>
References: <37896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37896#issuecomment-376701237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37896&attempt_id=ae9e9c93-9f96-49ae-b48b-9590d760274d)

Attempted: pantheon.pantheon-terminal

Partial log (click to expand)
```
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_privacy)
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_save_analysis)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/92wjazfxwjpwv6zkqr6xkdxcy1illhny-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v3lcrkp75gsvzdamwgdnfz802q8hvph6-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jd99116aq5lriwnh7v0sx6iz3j3wlwxw-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0i43mhvcq1137n3a17wp7i6i0v9w2lh2-pantheon-terminal-0.4.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0i43mhvcq1137n3a17wp7i6i0v9w2lh2-pantheon-terminal-0.4.3.drv' failed
```
