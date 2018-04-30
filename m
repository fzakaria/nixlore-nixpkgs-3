From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tox: libtoxcore and assorted tox client updates
Date: Mon, 30 Apr 2018 00:34:13 +0000
Message-ID: <39147.c385294704@nixpkgs.nixlore.dev>
In-Reply-To: <39147@nixpkgs.nixlore.dev>
References: <39147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39147#issuecomment-385294704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39147&attempt_id=0f4c6f02-dff9-43c4-b526-70704c3930b1)

Attempted: libtoxcore, qtox, ratox, toxic, toxvpn, utox

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v25i5inwkkw9klrjrx4x1qfcj2g9dj5a-toxvpn-2018-04-17/bin
patching script interpreter paths in /nix/store/v25i5inwkkw9klrjrx4x1qfcj2g9dj5a-toxvpn-2018-04-17
checking for references to /build in /nix/store/v25i5inwkkw9klrjrx4x1qfcj2g9dj5a-toxvpn-2018-04-17...
/nix/store/lir22fbzq5833chnrlkn39n40yqadf0z-libtoxcore-0.2.2
/nix/store/pil7ccdd9j0r33hv9zn7is5wghy49lbs-qtox-1.15.0
/nix/store/vglywllbd422g3fca8q09snfgk69iww8-ratox-0.4.20180303
/nix/store/0w963mxwckgc42m69k26farnd7n72qdb-toxic-0.8.2
/nix/store/v25i5inwkkw9klrjrx4x1qfcj2g9dj5a-toxvpn-2018-04-17
/nix/store/d7byjixlblkpgcrrq0zcizn7s4g42w7g-utox-0.17.0
```
