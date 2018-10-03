From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2.1 -> 2.3.3
Date: Wed, 03 Oct 2018 21:27:54 +0000
Message-ID: <47814.c426809876@nixpkgs.nixlore.dev>
In-Reply-To: <47814@nixpkgs.nixlore.dev>
References: <47814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47814#issuecomment-426809876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47814&attempt_id=ae261fce-53cd-4354-ac01-a902776d23bf)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/bin/doveadm
shrinking /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/bin/doveconf
gzipping man pages under /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/lib  /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/libexec  /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/bin  /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/sbin
patching script interpreter paths in /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3
/nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3...
moving /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/sbin/* to /nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3/bin
/nix/store/albrc7zb5adl9s9s8wvv55c50ajzsmvj-dovecot-2.3.3
```
