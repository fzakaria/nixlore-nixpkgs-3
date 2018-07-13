From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-2 -> 7.0.8-6
Date: Fri, 13 Jul 2018 10:02:52 +0000
Message-ID: <43469.c404788110@nixpkgs.nixlore.dev>
In-Reply-To: <43469@nixpkgs.nixlore.dev>
References: <43469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43469#issuecomment-404788110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43469&attempt_id=6c36cee0-df83-4d13-9861-03b7988ab8cf)

Attempted: imagemagick7

Partial log (click to expand)
```
/nix/store/zvc6f6kzq6yxkimyhmfjd9fx5nprf6qg-imagemagick-7.0.8-6/lib/libMagickCore-7.Q16HDRI.6.dylib: fixing dylib
/nix/store/zvc6f6kzq6yxkimyhmfjd9fx5nprf6qg-imagemagick-7.0.8-6/lib/libMagickWand-7.Q16HDRI.6.dylib: fixing dylib
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r04w8fpyvh8slsbacmg90f2gdnw31jk4-imagemagick-7.0.8-6-dev/lib  /nix/store/r04w8fpyvh8slsbacmg90f2gdnw31jk4-imagemagick-7.0.8-6-dev/bin
patching script interpreter paths in /nix/store/r04w8fpyvh8slsbacmg90f2gdnw31jk4-imagemagick-7.0.8-6-dev
/nix/store/r04w8fpyvh8slsbacmg90f2gdnw31jk4-imagemagick-7.0.8-6-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/r04w8fpyvh8slsbacmg90f2gdnw31jk4-imagemagick-7.0.8-6-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/r04w8fpyvh8slsbacmg90f2gdnw31jk4-imagemagick-7.0.8-6-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/409vx9ny102c7yn6fid3xv54yjaqx9fs-imagemagick-7.0.8-6-doc
```
