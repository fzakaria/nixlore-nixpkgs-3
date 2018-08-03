From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.2 -> 1.16.3
Date: Fri, 03 Aug 2018 15:21:36 +0000
Message-ID: <44404.c410287160@nixpkgs.nixlore.dev>
In-Reply-To: <44404@nixpkgs.nixlore.dev>
References: <44404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44404#issuecomment-410287160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44404&attempt_id=49a3b667-6862-4a32-b960-c326464a9185)

Attempted: bundler

Partial log (click to expand)
```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/bff52xb0yd64yg57jcid7n6r953xrs21-bundler-1.16.3/lib/ruby/gems/2.4.0/bin
  Gem home: /nix/store/bff52xb0yd64yg57jcid7n6r953xrs21-bundler-1.16.3/lib/ruby/gems/2.4.0
Successfully installed bundler-1.16.3
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bff52xb0yd64yg57jcid7n6r953xrs21-bundler-1.16.3
checking for references to /build in /nix/store/bff52xb0yd64yg57jcid7n6r953xrs21-bundler-1.16.3...
/nix/store/bff52xb0yd64yg57jcid7n6r953xrs21-bundler-1.16.3
```
