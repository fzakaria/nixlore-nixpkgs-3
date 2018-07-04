From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcgi: 0.10.6 -> 0.10.7
Date: Wed, 04 Jul 2018 06:50:03 +0000
Message-ID: <43000.c402380951@nixpkgs.nixlore.dev>
In-Reply-To: <43000@nixpkgs.nixlore.dev>
References: <43000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43000#issuecomment-402380951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43000&attempt_id=abbde163-7fc6-4af4-9672-456a4a705d4f)

Attempted: kcgi

Partial log (click to expand)
```
install -m 0555 kfcgi /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7//sbin
install -m 0444 template.xml sample.c samplepp.cc sample-fcgi.c sample-cgi.c /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7//share/kcgi
post-installation fixup
moving /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/man to /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/share/man
gzipping man pages under /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/lib  /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/sbin
patching script interpreter paths in /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7
moving /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/sbin/* to /nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7/bin
/nix/store/w575ynm71wib2063bm952v9hnxjxnpsz-kcgi-0.10.7
```
