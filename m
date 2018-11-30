From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 02:58:05 +0000
Message-ID: <51263.c443073885@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443073885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=c9bb1bf7-b3d6-409b-bee7-ae487061290e)

Attempted: gsignondPlugins.mail

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0sbj50x923pxa5h8kq1mvq7amhrdd5wp-gsignond-plugin-mail-0.3.0
shrinking /nix/store/0sbj50x923pxa5h8kq1mvq7amhrdd5wp-gsignond-plugin-mail-0.3.0/lib/gsignond/gplugins/libmail.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sbj50x923pxa5h8kq1mvq7amhrdd5wp-gsignond-plugin-mail-0.3.0/lib
patching script interpreter paths in /nix/store/0sbj50x923pxa5h8kq1mvq7amhrdd5wp-gsignond-plugin-mail-0.3.0
checking for references to /build in /nix/store/0sbj50x923pxa5h8kq1mvq7amhrdd5wp-gsignond-plugin-mail-0.3.0...
/nix/store/0sbj50x923pxa5h8kq1mvq7amhrdd5wp-gsignond-plugin-mail-0.3.0
```
