From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.64.0 -> 1.72.0
Date: Fri, 07 Sep 2018 06:47:06 +0000
Message-ID: <46290.c419340262@nixpkgs.nixlore.dev>
In-Reply-To: <46290@nixpkgs.nixlore.dev>
References: <46290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46290#issuecomment-419340262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46290&attempt_id=b3d2723d-6726-4b5c-bfdf-03408d7551b3)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0
gzipping man pages under /nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0/bin
patching script interpreter paths in /nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0
/nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0...
/nix/store/5lq109gp23h0mkra95fv8rlag9mlihaq-check_ssl_cert-1.72.0
```
