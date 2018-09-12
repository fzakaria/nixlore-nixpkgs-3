From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Wed, 12 Sep 2018 21:29:44 +0000
Message-ID: <46524.c420804425@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420804425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46524&attempt_id=7bc22e15-8455-452b-a472-18d3426e9dba)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i1893wiw5gp778qgg03d3mqy3zah15h-tor-0.3.4.8/bin
patching script interpreter paths in /nix/store/8i1893wiw5gp778qgg03d3mqy3zah15h-tor-0.3.4.8
/nix/store/8i1893wiw5gp778qgg03d3mqy3zah15h-tor-0.3.4.8/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8i1893wiw5gp778qgg03d3mqy3zah15h-tor-0.3.4.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/w0csdvqxswvbwn8mp6ajs0h3r3xk9xz9-tor-0.3.4.8-geoip
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w0csdvqxswvbwn8mp6ajs0h3r3xk9xz9-tor-0.3.4.8-geoip
checking for references to /build in /nix/store/w0csdvqxswvbwn8mp6ajs0h3r3xk9xz9-tor-0.3.4.8-geoip...
/nix/store/8i1893wiw5gp778qgg03d3mqy3zah15h-tor-0.3.4.8
```
