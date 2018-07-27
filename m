From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Fri, 27 Jul 2018 20:10:46 +0000
Message-ID: <41908.c408526521@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-408526521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=0a3b4cfd-c743-4547-abf6-7ebf12480a2a)

Attempted: skopeo

Partial log (click to expand)
```
shrinking /nix/store/m7vs4bzbpvycms7aggz395q8jixjxsdm-skopeo-0.1.30-bin/bin/skopeo
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7vs4bzbpvycms7aggz395q8jixjxsdm-skopeo-0.1.30-bin/bin
patching script interpreter paths in /nix/store/m7vs4bzbpvycms7aggz395q8jixjxsdm-skopeo-0.1.30-bin
checking for references to /build in /nix/store/m7vs4bzbpvycms7aggz395q8jixjxsdm-skopeo-0.1.30-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/i6rffvfhnfkji4mb2107rsrfa8jmljk1-skopeo-0.1.30-man
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i6rffvfhnfkji4mb2107rsrfa8jmljk1-skopeo-0.1.30-man
checking for references to /build in /nix/store/i6rffvfhnfkji4mb2107rsrfa8jmljk1-skopeo-0.1.30-man...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
```
