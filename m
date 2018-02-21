From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: remove upstreamed patches and workarounds (musl)
Date: Wed, 21 Feb 2018 18:50:55 +0000
Message-ID: <35284.c367430578@nixpkgs.nixlore.dev>
In-Reply-To: <35284@nixpkgs.nixlore.dev>
References: <35284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35284#issuecomment-367430578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35284&attempt_id=1853419c-d7a2-43a5-bb88-6707119b69e2)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-iperf-3.4.drv-0/iperf-3.4'
make[1]: Leaving directory '/private/tmp/nix-build-iperf-3.4.drv-0/iperf-3.4'
post-installation fixup
gzipping man pages under /nix/store/w0lwsj513pnb77bpsh0cq73ckqp7i9p8-iperf-3.4/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0lwsj513pnb77bpsh0cq73ckqp7i9p8-iperf-3.4/lib  /nix/store/w0lwsj513pnb77bpsh0cq73ckqp7i9p8-iperf-3.4/bin
patching script interpreter paths in /nix/store/w0lwsj513pnb77bpsh0cq73ckqp7i9p8-iperf-3.4
/nix/store/w0lwsj513pnb77bpsh0cq73ckqp7i9p8-iperf-3.4
```
