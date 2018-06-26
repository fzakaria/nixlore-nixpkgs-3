From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: add libappindicator-gtk3 for appindicator support
Date: Tue, 26 Jun 2018 15:20:20 +0000
Message-ID: <42184.c400349122@nixpkgs.nixlore.dev>
In-Reply-To: <42184@nixpkgs.nixlore.dev>
References: <42184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42184#issuecomment-400349122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42184&attempt_id=aefc2987-2f95-44ef-aa17-98bdadef0982)

Attempted: pasystray

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0
shrinking /nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0/bin/.pasystray-wrapped
gzipping man pages under /nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0/bin
patching script interpreter paths in /nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0
checking for references to /build in /nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0...
/nix/store/40anbhx8hcc6zg6cmnwp2gfl8yla1jd6-pasystray-0.6.0
```
