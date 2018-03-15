From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whois: fix darwin build
Date: Thu, 15 Mar 2018 04:44:22 +0000
Message-ID: <37062.c373259362@nixpkgs.nixlore.dev>
In-Reply-To: <37062@nixpkgs.nixlore.dev>
References: <37062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37062#issuecomment-373259362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37062&attempt_id=2fd8036b-6f5b-49d1-b1ca-4547208c9653)

Attempted: whois

Partial log (click to expand)
```
install -d /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0/share/man/man5/
install -m 0755 whois /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0/bin/
install -m 0644 whois.1 /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0/share/man/man1/
install -m 0644 whois.conf.5 /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0/share/man/man5/
post-installation fixup
gzipping man pages under /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0/bin
patching script interpreter paths in /nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0
/nix/store/43bn2w1crq4x5jq87pgk3lqj6nvq23ja-whois-5.3.0
```
