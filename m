From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 24 Oct 2018 14:08:00 +0000
Message-ID: <43133.c432672470@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-432672470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43133&attempt_id=28ada0a1-690a-43cb-9f63-07d389f75f74)

Attempted: gsignond, gsignondPlugins.sasl, gsignondPlugins.oauth, gsignondPlugins.lastfm, gsignondPlugins.mail, libsignon-glib

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qdjj493s7irx5wpd585nmzz9k9z4k94a-gsignond-plugin-sasl-2018-10-15/lib
patching script interpreter paths in /nix/store/qdjj493s7irx5wpd585nmzz9k9z4k94a-gsignond-plugin-sasl-2018-10-15
checking for references to /build in /nix/store/qdjj493s7irx5wpd585nmzz9k9z4k94a-gsignond-plugin-sasl-2018-10-15...
/nix/store/jncbq5kpaj8qz7k5aill8byll7yk9936-gsignond-2018-10-04
/nix/store/qdjj493s7irx5wpd585nmzz9k9z4k94a-gsignond-plugin-sasl-2018-10-15
/nix/store/y6ja4xd31z5gljjsbqwq1g39w3jdxcv6-gsignond-plugin-oauth-2018-10-15
/nix/store/a7jsignmf240pfcpiwqr598glk7mdbn8-gsignond-plugin-lastfm-2018-05-07
/nix/store/if2kzwvky6i1kxf8lgf85p0db5wlsyaz-gsignond-plugin-mail-2018-10-04
/nix/store/r9935znx25zxv7pg8y60p2a8hq7pg1hd-libsignon-glib-2018-10-24
```
