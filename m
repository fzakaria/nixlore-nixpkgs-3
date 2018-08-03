From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.2 -> 1.16.3
Date: Fri, 03 Aug 2018 15:21:34 +0000
Message-ID: <44404.c410287154@nixpkgs.nixlore.dev>
In-Reply-To: <44404@nixpkgs.nixlore.dev>
References: <44404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44404#issuecomment-410287154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44404&attempt_id=e53b9ed7-c168-4c88-ae49-598dcc58d6fc)

Attempted: bundler

Partial log (click to expand)
```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/i18wjrwmc2b52541p10q7a3hk213ihwa-bundler-1.16.3/lib/ruby/gems/2.4.0/bin
  Gem home: /nix/store/i18wjrwmc2b52541p10q7a3hk213ihwa-bundler-1.16.3/lib/ruby/gems/2.4.0
Successfully installed bundler-1.16.3
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i18wjrwmc2b52541p10q7a3hk213ihwa-bundler-1.16.3
checking for references to /build in /nix/store/i18wjrwmc2b52541p10q7a3hk213ihwa-bundler-1.16.3...
/nix/store/i18wjrwmc2b52541p10q7a3hk213ihwa-bundler-1.16.3
```
