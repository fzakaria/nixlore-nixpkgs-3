From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: init at 2017-10-11
Date: Thu, 17 May 2018 19:33:06 +0000
Message-ID: <40685.c389982786@nixpkgs.nixlore.dev>
In-Reply-To: <40685@nixpkgs.nixlore.dev>
References: <40685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40685#issuecomment-389982786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40685&attempt_id=51afb849-d86f-4af2-bc80-f933df805495)

Attempted: bashplotlib

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11/lib  /nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11/bin
patching script interpreter paths in /nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11
checking for references to /build in /nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11...
wrapping `/nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11/bin/scatter'...
wrapping `/nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11/bin/hist'...
/nix/store/vnq3bn6hnkrccx4qvd781hbrwm9azc91-bashplotlib-2017-10-11-2017-10-11
```
