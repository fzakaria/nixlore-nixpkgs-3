From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: 0.6.0 -> 0.7.0
Date: Mon, 01 Oct 2018 19:42:06 +0000
Message-ID: <47618.c426036936@nixpkgs.nixlore.dev>
In-Reply-To: <47618@nixpkgs.nixlore.dev>
References: <47618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47618#issuecomment-426036936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47618&attempt_id=bb42b89d-d8da-48b1-8555-22156ad45578)

Attempted: pasystray

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0
shrinking /nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0/bin/.pasystray-wrapped
gzipping man pages under /nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0/bin
patching script interpreter paths in /nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0
checking for references to /build in /nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0...
/nix/store/4nslqnm7qs6g2ds1wql419xiaaqq7f8v-pasystray-0.7.0
```
