From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.51.0 -> 1.64.0
Date: Fri, 30 Mar 2018 04:14:35 +0000
Message-ID: <38100.c377440913@nixpkgs.nixlore.dev>
In-Reply-To: <38100@nixpkgs.nixlore.dev>
References: <38100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38100#issuecomment-377440913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38100&attempt_id=8cba73d4-a035-424d-96e7-fd4d4b493b1c)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 755 check_ssl_cert /nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0/bin
mkdir -p /nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0/share/man/man1
install -m 644 check_ssl_cert.1 /nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0/share/man/man1/
post-installation fixup
gzipping man pages under /nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0/bin
patching script interpreter paths in /nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0
/nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/lx90ph23b6y9996i240mr1rs7mkqdpcj-check_ssl_cert-1.64.0
```
