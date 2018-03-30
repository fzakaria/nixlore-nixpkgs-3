From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: 2.6.0 -> 2.6.0
Date: Fri, 30 Mar 2018 01:27:57 +0000
Message-ID: <38084.c377419545@nixpkgs.nixlore.dev>
In-Reply-To: <38084@nixpkgs.nixlore.dev>
References: <38084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38084#issuecomment-377419545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38084&attempt_id=2a3d1e01-7463-4556-a535-62491fb2ebf2)

Attempted: rivet

Partial log (click to expand)
```
  return TargetIRAnalysis([this](const Function &F) {
                           ^
[ 41%] Building X86GenAsmMatcher.inc...
[ 41%] Building X86GenDAGISel.inc...
building of '/nix/store/xf4jw7a54gn7dxry8qqgb8vp0llqc8pv-rustc-1.24.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/3ga07ndrczi8v8chj01hp74n8jfavs83-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgn57njzs6p5cxilqsmrh0fy7pgijbwl-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8fqs49lbhxs80hqirazca1inizdh02qw-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5sfvwsc4id3610fxn2siq1nqwqn09waf-rivet-2.6.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5sfvwsc4id3610fxn2siq1nqwqn09waf-rivet-2.6.0.drv' failed
```
