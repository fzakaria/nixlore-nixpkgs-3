From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.3 -> 1.9.4
Date: Sun, 04 Mar 2018 14:06:25 +0000
Message-ID: <36290.c370231775@nixpkgs.nixlore.dev>
In-Reply-To: <36290@nixpkgs.nixlore.dev>
References: <36290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36290#issuecomment-370231775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36290&attempt_id=94bc5da2-ba57-447c-a798-2bf72886d7e1)

Partial log (click to expand)
```
shrinking /nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4/bin/mutt
gzipping man pages under /nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4/bin
patching script interpreter paths in /nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4
/nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
/nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4...
/nix/store/z7hchlzrj0vnl2q5ds1w2fbg9l9pl7f3-mutt-1.9.4
```
