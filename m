From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Wed, 28 Feb 2018 10:48:46 +0000
Message-ID: <35223.c369201618@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-369201618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35223&attempt_id=6640c63d-09b3-4659-a129-6358b53bd325)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1d2gfp2y3k1090zn68krp4fg8mn0q1a4-perl-Mail-Sendmail-0.80/lib 
patching script interpreter paths in /nix/store/1d2gfp2y3k1090zn68krp4fg8mn0q1a4-perl-Mail-Sendmail-0.80
checking for references to /tmp/nix-build-perl-Mail-Sendmail-0.80.drv-0 in /nix/store/1d2gfp2y3k1090zn68krp4fg8mn0q1a4-perl-Mail-Sendmail-0.80...
shrinking RPATHs of ELF executables and libraries in /nix/store/8qmr8f2kzmi307vk3k5lp1889xc90q4j-perl-Mail-Sendmail-0.80-devdoc
gzipping man pages under /nix/store/8qmr8f2kzmi307vk3k5lp1889xc90q4j-perl-Mail-Sendmail-0.80-devdoc/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8qmr8f2kzmi307vk3k5lp1889xc90q4j-perl-Mail-Sendmail-0.80-devdoc
checking for references to /tmp/nix-build-perl-Mail-Sendmail-0.80.drv-0 in /nix/store/8qmr8f2kzmi307vk3k5lp1889xc90q4j-perl-Mail-Sendmail-0.80-devdoc...
/nix/store/1d2gfp2y3k1090zn68krp4fg8mn0q1a4-perl-Mail-Sendmail-0.80
```
