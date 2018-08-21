From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 08:23:31 +0000
Message-ID: <43754.c414592778@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414592778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=8a93f2e7-408e-410a-9c3a-802d152e9317)

Attempted: digikam

Partial log (click to expand)
```
gzipping man pages under /nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0/lib  /nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0/bin
patching script interpreter paths in /nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0
/nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0/bin/.cleanup_digikamdb-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0/share/digikam/utils/digikam-camera: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/02hsi9cp2cl7p27y6iijsq5b1yy4bhwn-digikam-5.9.0
```
