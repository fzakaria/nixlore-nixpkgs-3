From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.9.1 -> 0.5.10
Date: Mon, 07 May 2018 11:45:43 +0000
Message-ID: <40111.c387039780@nixpkgs.nixlore.dev>
In-Reply-To: <40111@nixpkgs.nixlore.dev>
References: <40111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40111#issuecomment-387039780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40111&attempt_id=6ba7a89d-011f-4347-8a5f-60e963789006)

Attempted: dash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dash-0.5.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10
shrinking /nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10/bin/dash
gzipping man pages under /nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10/bin
patching script interpreter paths in /nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10
checking for references to /build in /nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10...
/nix/store/g7hkn4jw4ljw3jwf6j0nkrym7qw96lbh-dash-0.5.10
```
