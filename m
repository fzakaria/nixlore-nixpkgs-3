From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.64.0 -> 1.72.0
Date: Fri, 07 Sep 2018 08:21:53 +0000
Message-ID: <46290.c419362211@nixpkgs.nixlore.dev>
In-Reply-To: <46290@nixpkgs.nixlore.dev>
References: <46290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46290#issuecomment-419362211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46290&attempt_id=8e908cbf-fea8-447c-a262-42589c215368)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 755 check_ssl_cert /nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0/bin
mkdir -p /nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0/share/man/man1
install -m 644 check_ssl_cert.1 /nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0/share/man/man1/
post-installation fixup
gzipping man pages under /nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0/bin
patching script interpreter paths in /nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0
/nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/1yvlc1xqpi2dzqj9x4g9hgz7zmsdyfsl-check_ssl_cert-1.72.0
```
