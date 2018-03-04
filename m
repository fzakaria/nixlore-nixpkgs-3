From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: init at 0.6.0.0a
Date: Sun, 04 Mar 2018 20:42:16 +0000
Message-ID: <35473.c370262198@nixpkgs.nixlore.dev>
In-Reply-To: <35473@nixpkgs.nixlore.dev>
References: <35473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35473#issuecomment-370262198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35473&attempt_id=d9b1655e-7309-4961-887f-cdff9c662e31)

Partial log (click to expand)
```
shrinking /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a/bin/valentina
gzipping man pages under /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a/lib64  /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a/bin 
patching script interpreter paths in /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a
checking for references to /tmp/nix-build-valentina-0.6.0.0a.drv-0 in /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a...
moving /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a/lib64/* to /nix/store/adqr2yfkcp6q06agj1sgzbda7synswpw-valentina-0.6.0.0a/lib
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
```
