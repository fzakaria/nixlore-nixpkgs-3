From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2: 2.0.10 -> 2.0.11
Date: Thu, 31 May 2018 01:04:07 +0000
Message-ID: <41292.c393368454@nixpkgs.nixlore.dev>
In-Reply-To: <41292@nixpkgs.nixlore.dev>
References: <41292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41292#issuecomment-393368454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41292&attempt_id=64bf5293-2ac6-4de4-94c3-f466488fc709)

Attempted: iperf2

Partial log (click to expand)
```
make[1]: Leaving directory '/build/iperf-2.0.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11
shrinking /nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11/bin/iperf
gzipping man pages under /nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11/bin
patching script interpreter paths in /nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11
checking for references to /build in /nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11...
/nix/store/a0cxryi7qzsk1y4hq8r590jby7mk7b9m-iperf-2.0.11
```
