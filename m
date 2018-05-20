From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.38 -> 6.0.40
Date: Sun, 20 May 2018 22:09:43 +0000
Message-ID: <40836.c390516656@nixpkgs.nixlore.dev>
In-Reply-To: <40836@nixpkgs.nixlore.dev>
References: <40836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40836#issuecomment-390516656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40836&attempt_id=251a5d5f-5a5b-4fa3-ab66-c5670cc62bd9)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/97yqr2pq9zs4fmv6mh6phdqq4lrv1azi-praat-6.0.40
shrinking /nix/store/97yqr2pq9zs4fmv6mh6phdqq4lrv1azi-praat-6.0.40/bin/praat
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97yqr2pq9zs4fmv6mh6phdqq4lrv1azi-praat-6.0.40/bin
patching script interpreter paths in /nix/store/97yqr2pq9zs4fmv6mh6phdqq4lrv1azi-praat-6.0.40
checking for references to /build in /nix/store/97yqr2pq9zs4fmv6mh6phdqq4lrv1azi-praat-6.0.40...
/nix/store/97yqr2pq9zs4fmv6mh6phdqq4lrv1azi-praat-6.0.40
```
