From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.0 -> 9.12.1
Date: Sat, 17 Mar 2018 19:56:23 +0000
Message-ID: <37274.c373948205@nixpkgs.nixlore.dev>
In-Reply-To: <37274@nixpkgs.nixlore.dev>
References: <37274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37274#issuecomment-373948205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37274&attempt_id=110e8417-fb50-4419-b3ae-b75dbd80f92b)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5l03f6j43dhmazpajy3zzvi5482vycqx-bind-9.12.1-dnsutils/bin
patching script interpreter paths in /nix/store/5l03f6j43dhmazpajy3zzvi5482vycqx-bind-9.12.1-dnsutils
checking for references to /build in /nix/store/5l03f6j43dhmazpajy3zzvi5482vycqx-bind-9.12.1-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/6gmm30sa7vkb8qfrv1ss3q8dk1vf1222-bind-9.12.1-host
shrinking /nix/store/6gmm30sa7vkb8qfrv1ss3q8dk1vf1222-bind-9.12.1-host/bin/host
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gmm30sa7vkb8qfrv1ss3q8dk1vf1222-bind-9.12.1-host/bin
patching script interpreter paths in /nix/store/6gmm30sa7vkb8qfrv1ss3q8dk1vf1222-bind-9.12.1-host
checking for references to /build in /nix/store/6gmm30sa7vkb8qfrv1ss3q8dk1vf1222-bind-9.12.1-host...
/nix/store/1ly8n0jclp6v5izkila41g857y8lqxpq-bind-9.12.1
```
