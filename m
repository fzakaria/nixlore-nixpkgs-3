From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmime3: 3.2.1 -> 3.2.3
Date: Tue, 27 Nov 2018 17:50:47 +0000
Message-ID: <51125.c442153667@nixpkgs.nixlore.dev>
In-Reply-To: <51125@nixpkgs.nixlore.dev>
References: <51125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51125#issuecomment-442153667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51125&attempt_id=56df9649-99ab-480d-bc12-523b1b6a7b8e)

Attempted: gmime, gmime3

Partial log (click to expand)
```
Moving /nix/store/89r2q9i150rabqdswcs3p5lqpvif5qpy-gmime-3.2.3/share/gir-1.0 to /nix/store/vz818kqgrmhswr863a44kl70shx7pxjb-gmime-3.2.3-dev/share/gir-1.0
Removing empty /nix/store/89r2q9i150rabqdswcs3p5lqpvif5qpy-gmime-3.2.3/share/ and (possibly) its parents
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/89r2q9i150rabqdswcs3p5lqpvif5qpy-gmime-3.2.3/lib
patching script interpreter paths in /nix/store/89r2q9i150rabqdswcs3p5lqpvif5qpy-gmime-3.2.3
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vz818kqgrmhswr863a44kl70shx7pxjb-gmime-3.2.3-dev/lib
patching script interpreter paths in /nix/store/vz818kqgrmhswr863a44kl70shx7pxjb-gmime-3.2.3-dev
/nix/store/s9fkv8hisd5yymg7lxykrhhf1vjymzqs-gmime-2.6.23
/nix/store/89r2q9i150rabqdswcs3p5lqpvif5qpy-gmime-3.2.3
```
