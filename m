From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-extras: 5.7.1 -> 6.4.0
Date: Fri, 09 Nov 2018 14:03:10 +0000
Message-ID: <50022.c437368398@nixpkgs.nixlore.dev>
In-Reply-To: <50022@nixpkgs.nixlore.dev>
References: <50022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50022#issuecomment-437368398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50022&attempt_id=3c83baa4-a4ed-488b-9022-f266fa8ca254)

Attempted: opensmtpd-extras

Partial log (click to expand)
```
shrinking /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0/libexec/opensmtpd/queue-stub
shrinking /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0/libexec/opensmtpd/queue-ram
shrinking /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0/libexec/opensmtpd/queue-python
shrinking /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0/libexec/opensmtpd/queue-null
gzipping man pages under /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0/libexec
patching script interpreter paths in /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0
checking for references to /build in /nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0...
/nix/store/a9663jl7g9k6nzr15gr1zp7g868qgxhr-opensmtpd-extras-6.4.0
```
