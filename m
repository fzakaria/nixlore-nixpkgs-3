From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: 0.6.0 -> 0.7.0
Date: Mon, 01 Oct 2018 19:42:51 +0000
Message-ID: <47618.c426037129@nixpkgs.nixlore.dev>
In-Reply-To: <47618@nixpkgs.nixlore.dev>
References: <47618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47618#issuecomment-426037129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47618&attempt_id=78fcea2e-5e86-47fc-8211-d8238c1fd84a)

Attempted: pasystray

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0
shrinking /nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0/bin/.pasystray-wrapped
gzipping man pages under /nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0/bin
patching script interpreter paths in /nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0
checking for references to /build in /nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0...
/nix/store/0nxk4dhxmw18sv88alpampg2cs2vrkqf-pasystray-0.7.0
```
