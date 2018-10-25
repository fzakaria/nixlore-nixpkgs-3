From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.15 -> 1.5.3
Date: Thu, 25 Oct 2018 04:24:35 +0000
Message-ID: <49088.c432910106@nixpkgs.nixlore.dev>
In-Reply-To: <49088@nixpkgs.nixlore.dev>
References: <49088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49088#issuecomment-432910106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49088&attempt_id=2541c2ad-279b-454d-8be7-9ae13dfe1fff)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/bin/mosquitto_pub
shrinking /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/lib/libmosquittopp.so.1.5.3
shrinking /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/lib/libmosquitto.so.1.5.3
gzipping man pages under /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/lib  /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/bin  /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3
checking for references to /build in /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3...
moving /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/sbin/* to /nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3/bin
/nix/store/z4w2z2yvsl2bq26q65qlfg116jxpy4si-mosquitto-1.5.3
```
