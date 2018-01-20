From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sat, 20 Jan 2018 17:20:04 +0000
Message-ID: <34083.r90309156@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#pullrequestreview-90309156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
error: Could not compile `rsvg_internals`.

To learn more, run the command again with --verbose.
make[2]: *** [Makefile:1953: /private/tmp/nix-build-librsvg-2.42.0.drv-0/librsvg-2.42.0/rust/target/release/librsvg_internals.a] Error 101
make[2]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.0.drv-0/librsvg-2.42.0'
make[1]: *** [Makefile:1489: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.0.drv-0/librsvg-2.42.0'
make: *** [Makefile:912: all] Error 2
builder for '/nix/store/vshmh0gr0mlb0w1zq6ydl043hjrbiq6b-librsvg-2.42.0.drv' failed with exit code 2
error: build of '/nix/store/vshmh0gr0mlb0w1zq6ydl043hjrbiq6b-librsvg-2.42.0.drv' failed
```
