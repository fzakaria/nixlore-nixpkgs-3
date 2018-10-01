From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqprime: init at 8.7.2 & 8.8
Date: Mon, 01 Oct 2018 10:51:02 +0000
Message-ID: <47589.c425865758@nixpkgs.nixlore.dev>
In-Reply-To: <47589@nixpkgs.nixlore.dev>
References: <47589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47589#issuecomment-425865758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47589&attempt_id=10806b98-c14a-4d34-888b-cc037f589ae3)

Attempted: coqPackages.coqprime, coqPackages_8_7.coqprime

Partial log (click to expand)
```
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q27sznvg9msf1g3hqixc030jw7hcz5g3-coq8.8-coqprime-8.8/lib
make[1]: Leaving directory '/private/tmp/nix-build-coq8.7-coqprime-8.7.2.drv-0/source'
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbvzz51g41v9d8l6npb5w2sl4mfbvhs7-coq8.7-coqprime-8.7.2/lib
patching script interpreter paths in /nix/store/q27sznvg9msf1g3hqixc030jw7hcz5g3-coq8.8-coqprime-8.8
patching script interpreter paths in /nix/store/rbvzz51g41v9d8l6npb5w2sl4mfbvhs7-coq8.7-coqprime-8.7.2
/nix/store/q27sznvg9msf1g3hqixc030jw7hcz5g3-coq8.8-coqprime-8.8
/nix/store/rbvzz51g41v9d8l6npb5w2sl4mfbvhs7-coq8.7-coqprime-8.7.2
```
