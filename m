From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.23.1 -> 0.24.1
Date: Thu, 22 Nov 2018 22:21:31 +0000
Message-ID: <50929.c441128059@nixpkgs.nixlore.dev>
In-Reply-To: <50929@nixpkgs.nixlore.dev>
References: <50929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50929#issuecomment-441128059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50929&attempt_id=32f0de05-17e2-4327-8c1c-fbec7104bd38)

Attempted: sysdig

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1
shrinking /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1/bin/sysdig
shrinking /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1/bin/csysdig
gzipping man pages under /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1/bin
patching script interpreter paths in /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1
/nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1/bin/sysdig-probe-loader: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1...
/nix/store/vwissdr9iq91b0sqpc5jljwb80y9nblp-sysdig-0.24.1
```
