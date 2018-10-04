From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 0.12.0 -> 0.12.1
Date: Thu, 04 Oct 2018 20:24:42 +0000
Message-ID: <47870.c427156946@nixpkgs.nixlore.dev>
In-Reply-To: <47870@nixpkgs.nixlore.dev>
References: <47870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47870#issuecomment-427156946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47870&attempt_id=af6fef3b-632a-4773-878d-b847ab1efc3b)

Attempted: gnome3.gnome-session

Partial log (click to expand)
```
shrinking /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/bin/gnome-session-quit
shrinking /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/bin/gnome-session-inhibit
gzipping man pages under /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/libexec  /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/bin
patching script interpreter paths in /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1
/nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/bin/gnome-session-custom-session: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1/bin/.gnome-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1...
/nix/store/x071fafb3c0ca7ssc80q2g63jf5kw4gy-gnome-session-3.28.1
```
