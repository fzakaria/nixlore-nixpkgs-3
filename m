From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 07 Mar 2018 08:36:43 +0000
Message-ID: <36409.c371063656@nixpkgs.nixlore.dev>
In-Reply-To: <36409@nixpkgs.nixlore.dev>
References: <36409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36409#issuecomment-371063656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36409&attempt_id=09fdf1dd-21b9-45a1-93c8-50f87d705014)

Partial log (click to expand)
```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/0rz0s2j24244b05mdl22pcsqh4ij0lik-bundler-1.16.1/lib/ruby/gems/2.4.0/bin
  Gem home: /nix/store/0rz0s2j24244b05mdl22pcsqh4ij0lik-bundler-1.16.1/lib/ruby/gems/2.4.0
Successfully installed bundler-1.16.1
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0rz0s2j24244b05mdl22pcsqh4ij0lik-bundler-1.16.1
checking for references to /build in /nix/store/0rz0s2j24244b05mdl22pcsqh4ij0lik-bundler-1.16.1...
/nix/store/0rz0s2j24244b05mdl22pcsqh4ij0lik-bundler-1.16.1
```
