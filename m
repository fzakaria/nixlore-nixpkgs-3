From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Wed, 28 Feb 2018 10:48:14 +0000
Message-ID: <35223.c369201469@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-369201469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35223&attempt_id=60cfd67e-b7c3-493d-b5ec-65df24479b72)

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/l5d9p1ks03lzip4zys5lv4jhh56gir9l-perl-Mail-Sendmail-0.80/share/man/man3 to /nix/store/3wnrzyq6gc6rlf1fbyn1wk1j7qw2f84m-perl-Mail-Sendmail-0.80-devdoc/share/man/man3
Removing empty /nix/store/l5d9p1ks03lzip4zys5lv4jhh56gir9l-perl-Mail-Sendmail-0.80/share/man/ and (possibly) its parents
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5d9p1ks03lzip4zys5lv4jhh56gir9l-perl-Mail-Sendmail-0.80/lib
patching script interpreter paths in /nix/store/l5d9p1ks03lzip4zys5lv4jhh56gir9l-perl-Mail-Sendmail-0.80
gzipping man pages under /nix/store/3wnrzyq6gc6rlf1fbyn1wk1j7qw2f84m-perl-Mail-Sendmail-0.80-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3wnrzyq6gc6rlf1fbyn1wk1j7qw2f84m-perl-Mail-Sendmail-0.80-devdoc
/nix/store/l5d9p1ks03lzip4zys5lv4jhh56gir9l-perl-Mail-Sendmail-0.80
```
